//
//  Meal.swift
//  RecipeFinder
//
//  A recipe that comes from the internet (TheMealDB).
//  These are NOT saved on the phone. For saved data, see SavedData.swift.
//

import Foundation

/// One recipe from TheMealDB.
struct Meal: Identifiable, Hashable {
    let id: String
    let name: String
    let category: String      // like "Chicken" or "Dessert"
    let area: String          // the country or cuisine, like "Italian"
    let instructions: String
    let imageURL: String
    let youtubeURL: String
    let ingredients: [Ingredient]
}

/// One line of the ingredient list, like "2 cups" of "Flour".
struct Ingredient: Identifiable, Hashable {
    let id = UUID()           // a unique id so SwiftUI lists can tell rows apart
    let name: String
    let measure: String
}

/// What the website sends back. It always looks like this:
///
///     { "meals": [ { "idMeal": "52772", "strMeal": "Teriyaki Chicken", ... }, ... ] }
///
/// "meals" is null when nothing was found, so it is optional here.
///
/// We read each meal as a simple dictionary of [field name: value].
/// That is easier than writing out all 50+ fields the website sends.
/// A value is optional (String?) because some fields are null.
struct MealResponse: Decodable {
    let meals: [[String: String?]]?
}

extension Meal {
    /// Turns one meal dictionary from the website into a `Meal`.
    init(dictionary: [String: String?]) {
        // Drop the null values, so we get a plain [String: String].
        let data = dictionary.compactMapValues { $0 }

        id = data["idMeal"] ?? ""
        name = data["strMeal"] ?? "Unknown recipe"
        category = data["strCategory"] ?? ""
        area = data["strArea"] ?? ""
        instructions = data["strInstructions"] ?? ""
        imageURL = data["strMealThumb"] ?? ""
        youtubeURL = data["strYoutube"] ?? ""

        // The website sends the ingredients as 20 separate fields:
        //   strIngredient1 ... strIngredient20
        //   strMeasure1    ... strMeasure20
        // We go through all 20 and keep only the ones that are not empty.
        var list: [Ingredient] = []
        for number in 1...20 {
            let ingredientName = data["strIngredient\(number)"] ?? ""
            let measure = data["strMeasure\(number)"] ?? ""

            let cleanName = ingredientName.trimmingCharacters(in: .whitespacesAndNewlines)
            let cleanMeasure = measure.trimmingCharacters(in: .whitespacesAndNewlines)

            if !cleanName.isEmpty {
                list.append(Ingredient(name: cleanName, measure: cleanMeasure))
            }
        }
        ingredients = list
    }
}
