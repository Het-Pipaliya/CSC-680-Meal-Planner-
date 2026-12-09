//
//  FavoritesView.swift
//  RecipeFinder
//
//  Screen 3: all the recipes the user saved with the heart button.
//

import SwiftUI
import SwiftData

struct FavoritesView: View {
    // Read the saved favorites, newest first.
    @Query(sort: \FavoriteRecipe.dateAdded, order: .reverse)
    private var favorites: [FavoriteRecipe]

    @Environment(\.modelContext) private var modelContext

    var body: some View {
        NavigationStack {
            Group {
                if favorites.isEmpty {
                    ContentUnavailableView("No favorites yet",
                                           systemImage: "heart",
                                           description: Text("Tap the heart on a recipe to save it here."))
                } else {
                    List(favorites) { favorite in
                        NavigationLink {
                            RecipeDetailView(mealID: favorite.mealID)
                        } label: {
                            RecipeRow(name: favorite.name,
                                      imageURL: favorite.imageURL,
                                      subtitle: favorite.category)
                        }
                        // Swipe left on a row to remove it.
                        .swipeActions {
                            Button("Remove", role: .destructive) {
                                modelContext.delete(favorite)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView()
        .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
