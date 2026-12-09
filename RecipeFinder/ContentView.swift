//
//  ContentView.swift
//  RecipeFinder
//
//  The main screen: a tab bar at the bottom with the 5 parts of the app.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SearchView()
                .tabItem {
                    Label("Recipes", systemImage: "magnifyingglass")
                }

            PantryView()
                .tabItem {
                    Label("My Kitchen", systemImage: "refrigerator")
                }

            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart")
                }

            MealPlanView()
                .tabItem {
                    Label("Meal Plan", systemImage: "calendar")
                }

            ShoppingListView()
                .tabItem {
                    Label("Shopping", systemImage: "cart")
                }
        }
        .tint(.orange) // the app's main color
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
