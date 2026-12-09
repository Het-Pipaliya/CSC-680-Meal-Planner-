# Recipe Finder 🍳

**CSC 660/680 Final Project** · by Krushit Moradiya and Het Pipaliya

Recipe Finder helps you decide what to cook. You can search thousands of recipes, find recipes that use the food you already have, save your favorites, plan your meals for the week, and turn a recipe's ingredients into a shopping list, all in one app.

---

## Team

> **Milestone 1:** each team member adds their own GitHub username below and pushes it to the main branch.

| Name | GitHub username | Feature area (owner) |
|------|-----------------|----------------------|
| Krushit Moradiya | _add your username_ | Search, API and favorites |
| Het Pipaliya | _add your username_ | Recipe details, meal plan and shopping list |

---

## Proposal

### The problem
Every day we have to answer the same question: *"What should I eat?"* Recipes are spread across websites, videos and screenshots, and we often get to the store and forget half the ingredients. Recipe Finder puts finding, saving, planning and shopping in one simple app. It can even tell you what you can cook with the food you already have at home.

_(Edit this section in your own words: why does this matter to you?)_

### Must-have features
These are the features we commit to building.

| # | Feature | Description |
|---|---------|-------------|
| 1 | **Search recipes** | Type a name or an ingredient (like "pasta" or "rice"). The app shows recipes whose name matches AND recipes that use that ingredient, from TheMealDB API. |
| 2 | **Browse all recipes or by category** | Tap **All** to see every recipe in the database (about 600, A–Z), or tap a category (Beef, Chicken, Dessert, Vegan…). The screen shows how many recipes there are. |
| 3 | **Recipe details** | See the photo, category, cuisine, ingredients with amounts, and step-by-step instructions. |
| 4 | **Favorites** | Save a recipe with the heart button. Favorites are stored on the phone (SwiftData), so they are still there after the app closes. |
| 5 | **Weekly meal plan** | Add a recipe to a day of the week (Monday–Sunday), see the whole week, and remove meals. |
| 6 | **Cook with what I have** | In "My Kitchen", add the food you have at home (saved on the phone, with suggestions while you type). The app finds recipes that use your food and shows the best matches first, like "Uses 3 of your 4". |

### Nice-to-have features

| # | Feature | Status |
|---|---------|--------|
| 1 | **Shopping list**: add a recipe's ingredients with one tap, check items off, add your own items | ✅ Built |
| 2 | **"Surprise me"**: open a random recipe | ✅ Built |
| 3 | **Watch the video**: open the recipe's YouTube video | ✅ Built |
| 4 | **Filter by cuisine**: browse by country (Italian, Mexican, Japanese…) with `filter.php?a=` | ⬜ Not started |
| 5 | **Share a recipe**: send a recipe to a friend with `ShareLink` | ⬜ Not started |
| 6 | **My notes and rating**: write your own notes and give stars to a saved recipe | ⬜ Not started |

### Wireframes

![Wireframes](docs/wireframes.png)

1. **Search and browse:** a search bar (name or ingredient), scrollable **All** and category buttons, the number of recipes, and the list. "Surprise me" opens a random recipe.
2. **Recipe details:** photo, ingredients, instructions. Buttons: **Save** (heart), **Plan** (menu with the 7 days), **Shop** (adds the ingredients to the shopping list).
3. **My Kitchen:** type the food you have, and tap a suggestion to add it. "Find recipes I can make" opens the results.
4. **Recipes I can make:** recipes that use your food, with the best matches first. It also tells you if some food was not found in any recipe.
5. **Favorites:** saved recipes. Tap one to open it, or swipe to remove it.
6. **Meal plan:** one section per day. Tap a meal to open it, or swipe to remove it. "Clear Week" removes all of them.
7. **Shopping list:** "To buy" and "Bought" sections. Tap to check items off, type your own items, and use "Clear Bought".

---

## Work estimates and owners (Milestone 2)

We are a team of **2**, so the work is split into **2 parts of about the same size** (about 34–35 hours each). Each person owns different screens, so we rarely edit the same file at the same time.

### Krushit Moradiya: Search, API and favorites
| Task | Files | Estimate |
|------|-------|----------|
| API code: build URLs, download and decode JSON | `MealAPI.swift` | 4 h |
| Meal model: turn API data into Swift structs | `Meal.swift` | 3 h |
| Search screen: search bar, results list, loading and error states | `SearchView.swift` | 4 h |
| Category buttons | `SearchView.swift` | 3 h |
| "Surprise me" random recipe | `SearchView.swift` | 1 h |
| "All" button: download every recipe (a to z) once and reuse it | `MealAPI.swift`, `SearchView.swift` | 2 h |
| Smart search: name + ingredient results, without duplicates | `MealAPI.swift`, `SearchView.swift` | 2 h |
| FavoriteRecipe model (SwiftData) | `SavedData.swift` | 2 h |
| Favorites screen with swipe to remove | `FavoritesView.swift` | 3 h |
| Cook with what I have: API calls (recipes by ingredient, ingredient names) | `MealAPI.swift` | 2 h |
| Cook with what I have: combine the results, rank best matches, results screen | `PantryResultsView.swift` | 4 h |
| **Must-have total** | | **30 h** |
| Nice-to-have: **Filter by cuisine** (Italian, Mexican…) | `MealAPI.swift`, `SearchView.swift` | 4 h |
| **Total** | | **34 h** |

### Het Pipaliya: Recipe details, meal plan and shopping list
| Task | Files | Estimate |
|------|-------|----------|
| Recipe detail screen: photo, ingredients, instructions | `RecipeDetailView.swift` | 5 h |
| Shared row and photo views | `RecipeRow.swift` | 2 h |
| YouTube video link | `RecipeDetailView.swift` | 1 h |
| Heart button: save and un-save | `RecipeDetailView.swift` | 2 h |
| PlannedMeal and ShoppingItem models (SwiftData) | `SavedData.swift` | 2 h |
| "Plan" menu: add a recipe to a day | `RecipeDetailView.swift` | 2 h |
| Meal plan screen: sections per day, remove, clear week | `MealPlanView.swift` | 5 h |
| "Shop" button: add ingredients, skip duplicates | `RecipeDetailView.swift` | 2 h |
| Shopping list screen: check off, add your own, clear bought | `ShoppingListView.swift` | 4 h |
| Cook with what I have: PantryItem model (SwiftData) | `SavedData.swift` | 1 h |
| Cook with what I have: My Kitchen screen (add and remove food, suggestions while typing, Find button) | `PantryView.swift` | 5 h |
| **Must-have total** | | **31 h** |
| Nice-to-have: **My notes and rating** on saved recipes | `SavedData.swift`, `RecipeDetailView.swift` | 4 h |
| **Total** | | **35 h** |

### Shared by both of us
| Task | Estimate |
|------|----------|
| Project setup, tab bar with 5 tabs (`RecipeFinderApp.swift`, `ContentView.swift`) | 1 h |
| Testing on a device, fixing bugs | 2 h each |
| README and wireframes | 1 h each |
| Stretch goal, if we have time: **Share a recipe** with `ShareLink` | 2 h |

---

## How the code is organized

```
RecipeFinder/
├── RecipeFinderApp.swift       The app starts here; sets up SwiftData
├── ContentView.swift           The tab bar with the 5 tabs
├── Models/
│   ├── Meal.swift              A recipe from the internet (+ JSON reading)
│   └── SavedData.swift         Data saved on the phone: favorites, meal plan, shopping list, kitchen
├── Networking/
│   └── MealAPI.swift           All calls to TheMealDB website
└── Views/
    ├── SearchView.swift        Screen 1: search and categories
    ├── RecipeDetailView.swift  Screen 2: one recipe + Save / Plan / Shop buttons
    ├── PantryView.swift        Screen 3: My Kitchen (the food you have)
    ├── PantryResultsView.swift Screen 4: recipes you can make, best matches first
    ├── FavoritesView.swift     Screen 5: saved recipes
    ├── MealPlanView.swift      Screen 6: the week
    ├── ShoppingListView.swift  Screen 7: shopping list
    └── RecipeRow.swift         Small shared views (list row, photo)
```

**How data moves through the app:**
- **From the internet:** `MealAPI` downloads JSON, `Meal(dictionary:)` turns it into a `Meal`, and a view shows it.
- **All recipes:** the free API has no "give me everything" link, so `MealAPI.allRecipes()` asks for the recipes starting with a, b, c … z (26 requests) and the Search screen keeps them, so tapping **All** again is instant.
- **Cook with what I have:** the free API can only search ONE ingredient at a time, so `PantryResultsView` asks once per ingredient, counts how many of your ingredients each recipe uses, and sorts the recipes by that number.
- **Saved on the phone:** a view calls `modelContext.insert(...)` to save or `modelContext.delete(...)` to remove. Every screen that uses `@Query` updates by itself.

### Technologies
- **SwiftUI** for all screens
- **SwiftData** to save favorites, the meal plan and the shopping list on the phone
- **URLSession + async/await** to download data from the internet
- **TheMealDB API** (free, no sign-up) for recipes and photos

---

## How to run it

1. You need **Xcode 16 or newer**. The app runs on **iOS 17 or newer**.
2. Clone this repo and open `RecipeFinder.xcodeproj`.
3. Choose an iPhone simulator and press **Run** (⌘R).

No API key or account is needed.

---

## Attribution

- **Recipe data and photos:** [TheMealDB](https://www.themealdb.com). We use the free test key `1`, which TheMealDB allows for development and educational use.
- **Icons:** Apple SF Symbols.
- **AI help:** The starter code, wireframes and this proposal were drafted with help from Claude (Anthropic). We read and understand all of the code and will build the remaining features ourselves.
