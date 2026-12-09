//
//  RecipeDetailView.swift
//  RecipeFinder
//
//  Screen 2: one full recipe: photo, ingredients and steps.
//  From here the user can save it, add it to the meal plan,
//  or add its ingredients to the shopping list.
//

import SwiftUI
import SwiftData

struct RecipeDetailView: View {
    let mealID: String

    @State private var meal: Meal?
    @State private var errorMessage = ""

    // For the small pop-up message ("Added to Monday!")
    @State private var popUpMessage = ""
    @State private var showPopUp = false

    // SwiftData:
    //  - modelContext is used to add and delete saved data
    //  - @Query reads saved data and updates the screen when it changes
    @Environment(\.modelContext) private var modelContext
    @Query private var favorites: [FavoriteRecipe]
    @Query private var shoppingItems: [ShoppingItem]

    var body: some View {
        Group {
            if let meal {
                recipeContent(meal)
            } else if !errorMessage.isEmpty {
                ContentUnavailableView("Could not load recipe",
                                       systemImage: "exclamationmark.triangle",
                                       description: Text(errorMessage))
            } else {
                ProgressView("Loading recipe...")
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await loadRecipe()
        }
        .alert(popUpMessage, isPresented: $showPopUp) {
            Button("OK") { }
        }
    }

    // MARK: - Parts of the screen

    private func recipeContent(_ meal: Meal) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Big photo at the top.
                // (Color.clear + overlay stops a wide photo from
                //  making the screen wider than the phone.)
                Color.clear
                    .frame(height: 250)
                    .overlay {
                        RecipeImage(url: meal.imageURL)
                    }
                    .clipped()

                VStack(alignment: .leading, spacing: 16) {
                    Text(meal.name)
                        .font(.largeTitle)
                        .bold()

                    Text("\(meal.category) · \(meal.area)")
                        .foregroundStyle(.secondary)

                    actionButtons(meal)

                    Text("Ingredients")
                        .font(.title2)
                        .bold()

                    ForEach(meal.ingredients) { ingredient in
                        HStack {
                            Text("•")
                            Text(ingredient.name)
                            Spacer()
                            Text(ingredient.measure)
                                .foregroundStyle(.secondary)
                        }
                    }

                    Text("Instructions")
                        .font(.title2)
                        .bold()

                    Text(meal.instructions)

                    // Only show the video link if the recipe has one.
                    if let videoURL = URL(string: meal.youtubeURL), !meal.youtubeURL.isEmpty {
                        Link(destination: videoURL) {
                            Label("Watch the video on YouTube", systemImage: "play.rectangle.fill")
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
    }

    /// The three buttons: Save, Plan, Shop.
    private func actionButtons(_ meal: Meal) -> some View {
        HStack {
            // 1. Heart button: save or un-save this recipe.
            Button {
                toggleFavorite(meal)
            } label: {
                Label(isFavorite ? "Saved" : "Save",
                      systemImage: isFavorite ? "heart.fill" : "heart")
            }

            // 2. Menu: pick a day to add this recipe to the meal plan.
            Menu {
                ForEach(daysOfTheWeek, id: \.self) { day in
                    Button(day) {
                        addToPlan(meal, day: day)
                    }
                }
            } label: {
                Label("Plan", systemImage: "calendar.badge.plus")
            }

            // 3. Add all the ingredients to the shopping list.
            Button {
                addToShoppingList(meal)
            } label: {
                Label("Shop", systemImage: "cart.badge.plus")
            }
        }
        .buttonStyle(.bordered)
        .tint(.orange)
    }

    // MARK: - Actions

    /// True if this recipe is in the user's favorites.
    private var isFavorite: Bool {
        favorites.contains { $0.mealID == mealID }
    }

    private func toggleFavorite(_ meal: Meal) {
        if let savedRecipe = favorites.first(where: { $0.mealID == meal.id }) {
            // Already saved, so remove it.
            modelContext.delete(savedRecipe)
        } else {
            // Not saved yet, so save it.
            let favorite = FavoriteRecipe(mealID: meal.id,
                                          name: meal.name,
                                          category: meal.category,
                                          imageURL: meal.imageURL)
            modelContext.insert(favorite)
        }
    }

    private func addToPlan(_ meal: Meal, day: String) {
        let plannedMeal = PlannedMeal(mealID: meal.id,
                                      name: meal.name,
                                      imageURL: meal.imageURL,
                                      day: day)
        modelContext.insert(plannedMeal)
        showMessage("Added to \(day)!")
    }

    private func addToShoppingList(_ meal: Meal) {
        var addedCount = 0

        for ingredient in meal.ingredients {
            // Skip it if it's already on the list and not bought yet.
            let alreadyOnList = shoppingItems.contains { item in
                item.name.lowercased() == ingredient.name.lowercased() && !item.isBought
            }

            if !alreadyOnList {
                let item = ShoppingItem(name: ingredient.name,
                                        measure: ingredient.measure,
                                        recipeName: meal.name)
                modelContext.insert(item)
                addedCount += 1
            }
        }

        if addedCount == 0 {
            showMessage("These ingredients are already on your shopping list.")
        } else {
            showMessage("Added \(addedCount) items to your shopping list.")
        }
    }

    private func showMessage(_ text: String) {
        popUpMessage = text
        showPopUp = true
    }

    // MARK: - Loading data from the internet

    private func loadRecipe() async {
        if meal != nil { return } // already loaded

        do {
            meal = try await MealAPI.recipe(id: mealID)
            if meal == nil {
                errorMessage = "This recipe was not found."
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

#Preview {
    NavigationStack {
        RecipeDetailView(mealID: "52772") // Teriyaki Chicken Casserole
    }
    .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
