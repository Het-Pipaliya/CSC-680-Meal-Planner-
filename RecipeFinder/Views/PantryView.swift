//
//  PantryView.swift
//  RecipeFinder
//
//  Screen 6: "My Kitchen". The user adds the food they have at home.
//  Then "Find recipes I can make" opens PantryResultsView.
//

import SwiftUI
import SwiftData

struct PantryView: View {
    // The food the user has added, oldest first. Saved on the phone.
    @Query(sort: \PantryItem.dateAdded)
    private var pantryItems: [PantryItem]

    @Environment(\.modelContext) private var modelContext

    @State private var newIngredient = ""

    // All ingredient names from the website, used for suggestions while typing.
    @State private var allIngredientNames: [String] = []

    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Add food you have, like chicken", text: $newIngredient)
                        .autocorrectionDisabled()
                        .onSubmit {
                            addIngredient(newIngredient)
                        }

                    // Suggestions that match what the user is typing.
                    ForEach(suggestions, id: \.self) { name in
                        Button {
                            addIngredient(name)
                        } label: {
                            Label(name, systemImage: "plus.circle")
                        }
                    }
                } header: {
                    Text("Add food")
                } footer: {
                    Text("Tip: tap a suggestion so the name matches the recipe website.")
                }

                Section("In my kitchen") {
                    if pantryItems.isEmpty {
                        Text("Nothing yet. Add the food you have at home.")
                            .foregroundStyle(.secondary)
                    }

                    ForEach(pantryItems) { item in
                        Text(item.name)
                            // Swipe left on a row to remove it.
                            .swipeActions {
                                Button("Remove", role: .destructive) {
                                    modelContext.delete(item)
                                }
                            }
                    }
                }
            }
            .navigationTitle("My Kitchen")
            .safeAreaInset(edge: .bottom) {
                // A big button that stays at the bottom of the screen.
                NavigationLink {
                    PantryResultsView(ingredients: pantryItems.map { $0.name })
                } label: {
                    Label("Find recipes I can make", systemImage: "sparkle.magnifyingglass")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(pantryItems.isEmpty)
                .padding()
                .background(.bar)
            }
            .task {
                // Load the suggestion names the first time the screen appears.
                if allIngredientNames.isEmpty {
                    await loadIngredientNames()
                }
            }
        }
    }

    /// Up to 5 ingredient names that contain what the user typed.
    /// Example: "chi" -> "Chicken", "Chicken Breast", "Chickpeas", ...
    private var suggestions: [String] {
        let typed = newIngredient.trimmingCharacters(in: .whitespaces).lowercased()
        if typed.count < 2 {
            return []
        }
        let matches = allIngredientNames.filter { $0.lowercased().contains(typed) }
        return Array(matches.prefix(5))
    }

    private func addIngredient(_ name: String) {
        let cleanName = name.trimmingCharacters(in: .whitespaces)
        if cleanName.isEmpty { return }

        // Don't add the same food twice.
        let alreadyAdded = pantryItems.contains { $0.name.lowercased() == cleanName.lowercased() }
        if !alreadyAdded {
            modelContext.insert(PantryItem(name: cleanName))
        }

        newIngredient = "" // empty the text box
    }

    private func loadIngredientNames() async {
        do {
            allIngredientNames = try await MealAPI.allIngredientNames()
        } catch {
            // Not a big problem: the user can still type names without suggestions.
            print("Could not load ingredient names: \(error)")
        }
    }
}

#Preview {
    PantryView()
        .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
