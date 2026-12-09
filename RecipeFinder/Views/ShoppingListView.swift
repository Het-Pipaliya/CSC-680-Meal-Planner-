//
//  ShoppingListView.swift
//  RecipeFinder
//
//  Screen 5: the shopping list.
//  Items come from the "Shop" button on a recipe's screen,
//  or the user can type their own.
//

import SwiftUI
import SwiftData

struct ShoppingListView: View {
    // Read the saved items, oldest first.
    @Query(sort: \ShoppingItem.dateAdded)
    private var items: [ShoppingItem]

    @Environment(\.modelContext) private var modelContext

    @State private var newItemName = ""

    var body: some View {
        // Split the list into two parts.
        let itemsToBuy = items.filter { !$0.isBought }
        let boughtItems = items.filter { $0.isBought }

        NavigationStack {
            List {
                // A text box to add your own item.
                HStack {
                    TextField("Add an item", text: $newItemName)
                        .onSubmit {
                            addItem()
                        }
                    Button("Add") {
                        addItem()
                    }
                    .disabled(newItemName.trimmingCharacters(in: .whitespaces).isEmpty)
                }

                Section("To buy") {
                    if itemsToBuy.isEmpty {
                        Text("Nothing to buy. Add ingredients from a recipe.")
                            .foregroundStyle(.secondary)
                    }
                    ForEach(itemsToBuy) { item in
                        itemRow(item)
                    }
                }

                if !boughtItems.isEmpty {
                    Section("Bought") {
                        ForEach(boughtItems) { item in
                            itemRow(item)
                        }
                    }
                }
            }
            .navigationTitle("Shopping List")
            .toolbar {
                Button("Clear Bought") {
                    for item in boughtItems {
                        modelContext.delete(item)
                    }
                }
                .disabled(boughtItems.isEmpty)
            }
        }
    }

    /// One item. Tap it to check it off (or un-check it).
    private func itemRow(_ item: ShoppingItem) -> some View {
        Button {
            item.isBought.toggle() // SwiftData saves this change by itself
        } label: {
            HStack {
                Image(systemName: item.isBought ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(item.isBought ? Color.green : Color.gray)

                VStack(alignment: .leading) {
                    Text(item.name)
                        .strikethrough(item.isBought)

                    if !item.recipeName.isEmpty {
                        Text("For: \(item.recipeName)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                Text(item.measure)
                    .foregroundStyle(.secondary)
            }
        }
        .foregroundStyle(.primary) // keep the text black, not blue
        // Swipe left on a row to delete it.
        .swipeActions {
            Button("Delete", role: .destructive) {
                modelContext.delete(item)
            }
        }
    }

    private func addItem() {
        let name = newItemName.trimmingCharacters(in: .whitespaces)
        if name.isEmpty { return }

        let item = ShoppingItem(name: name, measure: "", recipeName: "")
        modelContext.insert(item)
        newItemName = "" // empty the text box
    }
}

#Preview {
    ShoppingListView()
        .modelContainer(for: [FavoriteRecipe.self, PlannedMeal.self, ShoppingItem.self, PantryItem.self], inMemory: true)
}
