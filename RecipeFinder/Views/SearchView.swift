//
//  SearchView.swift
//  RecipeFinder
//
//  Screen 1: search for recipes by name or ingredient,
//  see ALL recipes, or browse them by category.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @State private var meals: [Meal] = []
    @State private var categories: [String] = []
    @State private var selectedCategory = "All"
    @State private var isLoading = false
    @State private var errorMessage = ""

    // Every recipe, saved here after the first download so "All" is instant next time.
    @State private var allMeals: [Meal] = []

    // The screens the user has opened on top of this one.
    // Adding a meal to this list opens its detail screen.
    @State private var path: [Meal] = []

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 0) {
                categoryButtons
                results
            }
            .navigationTitle("Recipes")
            .searchable(text: $searchText, prompt: "Search by name or ingredient")
            .onSubmit(of: .search) {
                // The user pressed the search button on the keyboard.
                Task { await search() }
            }
            .onChange(of: searchText) {
                // The search box was cleared, so show the category again.
                if searchText.isEmpty {
                    Task { await loadCategory() }
                }
            }
            .toolbar {
                Button("Surprise me", systemImage: "dice") {
                    Task { await openRandomRecipe() }
                }
            }
            // When a Meal is added to `path`, show this screen for it.
            .navigationDestination(for: Meal.self) { meal in
                RecipeDetailView(mealID: meal.id)
            }
            .task {
                // Runs when the screen appears. Only load the first time.
                if categories.isEmpty {
                    await loadCategories()
                    await loadCategory()
                }
            }
        }
    }

    // MARK: - Parts of the screen

    /// A row of category buttons you can scroll sideways: All, Beef, Chicken, Dessert, ...
    private var categoryButtons: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(["All"] + categories, id: \.self) { category in
                    Button(category) {
                        selectedCategory = category
                        if searchText.isEmpty {
                            Task { await loadCategory() }
                        } else {
                            searchText = "" // .onChange above will load the category
                        }
                    }
                    .buttonStyle(.bordered)
                    .tint(category == selectedCategory ? Color.orange : Color.gray)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }

    /// The list of recipes, or a loading spinner, or a message.
    @ViewBuilder
    private var results: some View {
        if isLoading {
            ProgressView("Loading...")
                .frame(maxHeight: .infinity)
        } else if !errorMessage.isEmpty {
            ContentUnavailableView("Something went wrong",
                                   systemImage: "wifi.exclamationmark",
                                   description: Text(errorMessage))
        } else if meals.isEmpty {
            ContentUnavailableView.search(text: searchText)
        } else {
            List {
                // How many recipes are showing, like "612 recipes".
                Text("\(meals.count) recipes")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                ForEach(meals) { meal in
                    NavigationLink(value: meal) {
                        RecipeRow(name: meal.name, imageURL: meal.imageURL, subtitle: meal.category)
                    }
                }
            }
            .listStyle(.plain)
        }
    }

    // MARK: - Loading data from the internet

    private func loadCategories() async {
        do {
            categories = try await MealAPI.categories()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func loadCategory() async {
        isLoading = true
        errorMessage = ""
        do {
            if selectedCategory == "All" {
                // Download every recipe only the first time, then reuse it.
                if allMeals.isEmpty {
                    allMeals = try await MealAPI.allRecipes()
                }
                meals = allMeals
            } else {
                meals = try await MealAPI.meals(inCategory: selectedCategory)
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    private func search() async {
        isLoading = true
        errorMessage = ""
        do {
            meals = try await MealAPI.smartSearch(searchText)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    private func openRandomRecipe() async {
        do {
            if let meal = try await MealAPI.randomRecipe() {
                path.append(meal) // opens the detail screen
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

#Preview {
    SearchView()
        .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
