//
//  RecipeFinderApp.swift
//  RecipeFinder
//
//  The app starts here.
//

import SwiftUI
import SwiftData

@main
struct RecipeFinderApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // SwiftData saves these three kinds of data on the phone,
        // so they are still there after the app is closed.
        .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self])
    }
}
