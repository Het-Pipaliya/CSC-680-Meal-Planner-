//
//  MealPlanView.swift
//  RecipeFinder
//
//  Screen 4: the weekly meal plan, one section for each day.
//  Recipes are added from the "Plan" button on a recipe's screen.
//

import SwiftUI
import SwiftData

struct MealPlanView: View {
    @Query private var plannedMeals: [PlannedMeal]
    @Environment(\.modelContext) private var modelContext

    @State private var showClearQuestion = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(daysOfTheWeek, id: \.self) { day in
                    Section(day) {
                        // Only the meals planned for this day.
                        let mealsForDay = plannedMeals.filter { $0.day == day }

                        if mealsForDay.isEmpty {
                            Text("Nothing planned")
                                .foregroundStyle(.secondary)
                        }

                        ForEach(mealsForDay) { plannedMeal in
                            NavigationLink {
                                RecipeDetailView(mealID: plannedMeal.mealID)
                            } label: {
                                RecipeRow(name: plannedMeal.name, imageURL: plannedMeal.imageURL)
                            }
                            // Swipe left on a row to remove it.
                            .swipeActions {
                                Button("Remove", role: .destructive) {
                                    modelContext.delete(plannedMeal)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Meal Plan")
            .toolbar {
                Button("Clear Week") {
                    showClearQuestion = true
                }
                .disabled(plannedMeals.isEmpty)
            }
            // Ask "are you sure?" before deleting everything.
            .confirmationDialog("Remove all meals from this week?",
                                isPresented: $showClearQuestion,
                                titleVisibility: .visible) {
                Button("Clear Week", role: .destructive) {
                    clearWeek()
                }
            }
        }
    }

    private func clearWeek() {
        for plannedMeal in plannedMeals {
            modelContext.delete(plannedMeal)
        }
    }
}

#Preview {
    MealPlanView()
        .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
