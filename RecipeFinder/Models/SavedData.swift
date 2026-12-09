//
//  SavedData.swift
//  RecipeFinder
//
//  Everything the app saves ON THE PHONE with SwiftData.
//  @Model tells SwiftData "save objects of this class".
//

import Foundation
import SwiftData

/// The days we show on the Meal Plan screen, in order.
let daysOfTheWeek = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

/// A recipe the user saved with the heart button.
@Model
class FavoriteRecipe {
    var mealID: String        // the recipe's id on TheMealDB, used to load it again
    var name: String
    var category: String
    var imageURL: String
    var dateAdded: Date

    init(mealID: String, name: String, category: String, imageURL: String) {
        self.mealID = mealID
        self.name = name
        self.category = category
        self.imageURL = imageURL
        self.dateAdded = Date()
    }
}

/// A recipe the user put on one day of the weekly meal plan.
@Model
class PlannedMeal {
    var mealID: String
    var name: String
    var imageURL: String
    var day: String           // one of `daysOfTheWeek`, like "Monday"

    init(mealID: String, name: String, imageURL: String, day: String) {
        self.mealID = mealID
        self.name = name
        self.imageURL = imageURL
        self.day = day
    }
}

/// One food the user has at home, on the "My Kitchen" screen.
@Model
class PantryItem {
    var name: String          // like "Chicken"
    var dateAdded: Date

    init(name: String) {
        self.name = name
        self.dateAdded = Date()
    }
}

/// One thing to buy on the shopping list.
@Model
class ShoppingItem {
    var name: String          // like "Chicken thighs"
    var measure: String       // like "500g" (can be empty)
    var recipeName: String    // which recipe it came from (empty if the user typed it)
    var isBought: Bool
    var dateAdded: Date

    init(name: String, measure: String, recipeName: String) {
        self.name = name
        self.measure = measure
        self.recipeName = recipeName
        self.isBought = false
        self.dateAdded = Date()
    }
}
