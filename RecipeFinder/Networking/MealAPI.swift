//
//  MealAPI.swift
//  RecipeFinder
//
//  All the code that talks to the TheMealDB website lives here.
//  Website: https://www.themealdb.com
//  We use the free test key "1", which is allowed for learning and school projects.
//

import Foundation

enum MealAPI {

    static let baseURL = "https://www.themealdb.com/api/json/v1/1/"

    /// Search recipes by name, for example "pasta".
    static func search(name: String) async throws -> [Meal] {
        try await getMeals(from: "search.php", parameters: ["s": name])
    }

    /// Smart search: finds recipes whose NAME or INGREDIENT matches the text.
    /// Example: "rice" finds "Rice Pudding" (name) AND every recipe that uses rice (ingredient).
    static func smartSearch(_ text: String) async throws -> [Meal] {
        let byName = try await search(name: text)
        let byIngredient = try await meals(withIngredient: text)

        // Put both lists together, but keep each recipe only once.
        var results: [Meal] = []
        var seenIDs: Set<String> = []
        for meal in byName + byIngredient {
            if !seenIDs.contains(meal.id) {
                results.append(meal)
                seenIDs.insert(meal.id)
            }
        }
        return results
    }

    /// Get EVERY recipe in the database (about 600).
    /// The free API has no "give me everything" link, so we ask for
    /// the recipes starting with "a", then "b", ... all the way to "z".
    static func allRecipes() async throws -> [Meal] {
        var allMeals: [Meal] = []
        for letter in "abcdefghijklmnopqrstuvwxyz" {
            let meals = try await getMeals(from: "search.php", parameters: ["f": String(letter)])
            allMeals.append(contentsOf: meals)
        }
        // Sort by name, A to Z.
        return allMeals.sorted { $0.name < $1.name }
    }

    /// Get all recipes in one category, for example "Seafood".
    /// Note: this only sends the id, name and photo (no ingredients).
    /// That is OK, because the detail screen loads the full recipe by id.
    static func meals(inCategory category: String) async throws -> [Meal] {
        try await getMeals(from: "filter.php", parameters: ["c": category])
    }

    /// Get one full recipe (with ingredients and steps) by its id.
    static func recipe(id: String) async throws -> Meal? {
        let meals = try await getMeals(from: "lookup.php", parameters: ["i": id])
        return meals.first
    }

    /// Get one random recipe.
    static func randomRecipe() async throws -> Meal? {
        let meals = try await getMeals(from: "random.php")
        return meals.first
    }

    /// Get the names of all categories: "Beef", "Chicken", "Dessert", ...
    static func categories() async throws -> [String] {
        // The website sends: { "meals": [ { "strCategory": "Beef" }, ... ] }
        // So we can read it like meals, and keep only the category of each one.
        let list = try await getMeals(from: "list.php", parameters: ["c": "list"])
        return list.map { $0.category }
    }

    /// Get all recipes that use one ingredient, for example "Chicken".
    /// Note: the free API only lets us ask about ONE ingredient at a time.
    /// Like filter.php?c=, this only sends the id, name and photo.
    static func meals(withIngredient ingredient: String) async throws -> [Meal] {
        // The website wants underscores instead of spaces: "chicken breast" -> "chicken_breast"
        let name = ingredient.replacingOccurrences(of: " ", with: "_")
        return try await getMeals(from: "filter.php", parameters: ["i": name])
    }

    /// Get the names of all ingredients the website knows: "Chicken", "Garlic", ...
    /// We show these as suggestions while the user types.
    static func allIngredientNames() async throws -> [String] {
        // The website sends: { "meals": [ { "idIngredient": "1", "strIngredient": "Chicken", ... }, ... ] }
        let list = try await getDictionaries(from: "list.php", parameters: ["i": "list"])

        var names: [String] = []
        for item in list {
            let data = item.compactMapValues { $0 } // drop the null values
            if let name = data["strIngredient"] {
                names.append(name)
            }
        }
        return names.sorted()
    }

    // MARK: - Helpers

    /// Downloads a list of recipes and turns each one into a `Meal`.
    private static func getMeals(from endpoint: String, parameters: [String: String] = [:]) async throws -> [Meal] {
        let dictionaries = try await getDictionaries(from: endpoint, parameters: parameters)
        return dictionaries.map { Meal(dictionary: $0) }
    }

    /// Downloads JSON from the website and returns the list inside "meals".
    ///
    /// Example: endpoint "search.php" + parameters ["s": "pasta"] becomes
    /// https://www.themealdb.com/api/json/v1/1/search.php?s=pasta
    private static func getDictionaries(from endpoint: String, parameters: [String: String] = [:]) async throws -> [[String: String?]] {
        // 1. Build the URL. URLComponents safely handles spaces and special characters.
        guard var components = URLComponents(string: baseURL + endpoint) else {
            throw URLError(.badURL)
        }
        if !parameters.isEmpty {
            components.queryItems = parameters.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        guard let url = components.url else {
            throw URLError(.badURL)
        }

        // 2. Download the data. `await` waits without freezing the app.
        let (data, _) = try await URLSession.shared.data(from: url)

        // 3. Turn the JSON into Swift values.
        let response = try JSONDecoder().decode(MealResponse.self, from: data)

        // 4. No results? The website sends null, so we return an empty list.
        return response.meals ?? []
    }
}
