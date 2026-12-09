//
//  PantryResultsView.swift
//  RecipeFinder
//
//  Screen 7: "Recipes I Can Make". Shows recipes that use the food from My Kitchen.
//  The best matches (the ones that use the most of your food) are at the top.
//

import SwiftUI

/// One recipe, plus which of the user's ingredients it uses.
struct RecipeMatch: Identifiable {
    let meal: Meal
    var usedIngredients: [String]

    var id: String { meal.id }
}

struct PantryResultsView: View {
    let ingredients: [String]    // the food from My Kitchen

    @State private var matches: [RecipeMatch] = []
    @State private var notFound: [String] = []    // food that no recipe uses
    @State private var isLoading = true
    @State private var errorMessage = ""

    var body: some View {
        Group {
            if isLoading {
                ProgressView("Looking for recipes...")
            } else if !errorMessage.isEmpty {
                ContentUnavailableView("Something went wrong",
                                       systemImage: "wifi.exclamationmark",
                                       description: Text(errorMessage))
            } else if matches.isEmpty {
                ContentUnavailableView("No recipes found",
                                       systemImage: "refrigerator",
                                       description: Text("Try other food, or pick names from the suggestions."))
            } else {
                resultsList
            }
        }
        .navigationTitle("Recipes I Can Make")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            // Only search once (not again when coming back from a recipe).
            if isLoading {
                await findRecipes()
            }
        }
    }

    private var resultsList: some View {
        List {
            if !notFound.isEmpty {
                Section {
                    Text("No recipes use: \(notFound.joined(separator: ", ")). Check the spelling or pick a suggestion.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            Section("\(matches.count) recipes") {
                ForEach(matches) { match in
                    NavigationLink {
                        RecipeDetailView(mealID: match.meal.id)
                    } label: {
                        RecipeRow(name: match.meal.name,
                                  imageURL: match.meal.imageURL,
                                  subtitle: matchText(match))
                    }
                }
            }
        }
    }

    /// Like "Uses 2 of your 3: Chicken, Garlic"
    private func matchText(_ match: RecipeMatch) -> String {
        let used = match.usedIngredients.joined(separator: ", ")
        return "Uses \(match.usedIngredients.count) of your \(ingredients.count): \(used)"
    }

    // MARK: - Finding recipes

    private func findRecipes() async {
        isLoading = true
        errorMessage = ""
        notFound = []

        // Key = the recipe's id. This way each recipe is in the list only once.
        var matchesByID: [String: RecipeMatch] = [:]

        do {
            // The free API can only look up ONE ingredient at a time,
            // so we ask once for each ingredient and combine the answers.
            for ingredient in ingredients {
                let meals = try await MealAPI.meals(withIngredient: ingredient)

                if meals.isEmpty {
                    notFound.append(ingredient)
                }

                for meal in meals {
                    if matchesByID[meal.id] == nil {
                        // First time we see this recipe.
                        matchesByID[meal.id] = RecipeMatch(meal: meal, usedIngredients: [])
                    }
                    matchesByID[meal.id]?.usedIngredients.append(ingredient)
                }
            }

            // Recipes that use the most of your food come first.
            // If two recipes are tied, sort them by name (A to Z).
            matches = matchesByID.values.sorted { first, second in
                if first.usedIngredients.count != second.usedIngredients.count {
                    return first.usedIngredients.count > second.usedIngredients.count
                }
                return first.meal.name < second.meal.name
            }
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}

#Preview {
    NavigationStack {
        PantryResultsView(ingredients: ["Chicken", "Garlic", "Rice"])
    }
    .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
