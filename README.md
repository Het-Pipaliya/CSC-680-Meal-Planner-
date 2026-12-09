# Recipe Finder 🍳

**CSC 660/680 Final Project**
**Team:** Krushit Moradiya and Het Pipaliya

Recipe Finder is an iPhone app that helps you decide what to cook. You can search for recipes, find recipes that use the food you already have at home, save your favorites, plan your meals for the week, and make a shopping list. Everything is in one app.

---

## Team

| Name | GitHub | What I own |
|------|--------|------------|
| Krushit Moradiya | [krushitmoradiya](https://github.com/krushitmoradiya) | Search, API and Favorites |
| Het Pipaliya | [Het-Pipaliya](https://github.com/Het-Pipaliya) | Recipe details, Meal Plan, Shopping List and My Kitchen |

---

## The problem

We are two busy college students. Every day we ask the same question: "What should we cook today?" We often have food at home but no idea what to make with it, so the food goes bad or we order takeout. Recipes are spread across many websites and videos, and when we go to the store we forget what to buy.

Recipe Finder fixes this. You can find a recipe, see what you can cook with the food you already have, plan your week, and make a shopping list. We want to save time and money, waste less food, and eat better at home.

---

## Must-have features

These are the features we promised to build. **All of them are done.**

| # | Feature | What it does | Status |
|---|---------|--------------|--------|
| 1 | **Search** | Type a recipe name or a food (like "pasta" or "rice"). The app shows recipes with that name and recipes that use that food. | ✅ Done |
| 2 | **Browse** | Tap **All** to see every recipe (about 600, A to Z), or tap a category like Beef, Chicken or Dessert. The screen shows how many recipes there are. | ✅ Done |
| 3 | **Recipe details** | See the photo, category, country, ingredients with amounts, and the steps to cook it. | ✅ Done |
| 4 | **Favorites** | Tap the heart to save a recipe. It stays saved even after you close the app. | ✅ Done |
| 5 | **Weekly meal plan** | Add a recipe to any day (Monday to Sunday), see your whole week, and remove meals. | ✅ Done |
| 6 | **Cook with what I have** | In "My Kitchen", add the food you have at home. The app finds recipes that use your food and shows the best matches first, like "Uses 3 of your 4". | ✅ Done |

## Nice-to-have features

These are extra features. We build them if we have time.

| # | Feature | What it does | Status |
|---|---------|--------------|--------|
| 1 | **Shopping list** | Add all the ingredients of a recipe with one tap. Check items off and add your own. | ✅ Done |
| 2 | **Surprise me** | Opens a random recipe. | ✅ Done |
| 3 | **Watch the video** | Opens the recipe's YouTube video. | ✅ Done |
| 4 | **Filter by country** | Browse recipes by country, like Italian, Mexican or Japanese. | ⬜ Not started |
| 5 | **Share a recipe** | Send a recipe to a friend. | ⬜ Not started |
| 6 | **My notes and rating** | Write your own notes and give stars to a saved recipe. | ⬜ Not started |

---

## Wireframes

![Wireframes](docs/wireframes.png)

1. **Search:** a search bar, category buttons (All, Beef, Chicken…), the number of recipes, and the list. "Surprise me" opens a random recipe.
2. **Recipe details:** photo, ingredients and steps. Three buttons: **Save** (heart), **Plan** (pick a day), **Shop** (add ingredients to the shopping list).
3. **My Kitchen:** type the food you have and tap a suggestion to add it. Then tap "Find recipes I can make".
4. **Recipes I can make:** recipes that use your food, best matches first.
5. **Favorites:** your saved recipes. Tap to open, swipe to remove.
6. **Meal plan:** one section for each day. Tap to open, swipe to remove, or "Clear Week".
7. **Shopping list:** "To buy" and "Bought". Tap to check off, add your own items, or "Clear Bought".

---

## Who does what (work estimates)

We split the work into two parts of about the same size. Each of us owns different screens, so we don't edit the same files at the same time.

### Krushit Moradiya: Search, API and Favorites

| Task | Files | Hours |
|------|-------|-------|
| Code that talks to the recipe website | `MealAPI.swift` | 4 |
| Recipe model | `Meal.swift` | 3 |
| Search screen (search bar, list, loading and errors) | `SearchView.swift` | 4 |
| Category buttons | `SearchView.swift` | 3 |
| "Surprise me" button | `SearchView.swift` | 1 |
| "All" button (load every recipe once) | `MealAPI.swift`, `SearchView.swift` | 2 |
| Search by name and by food, with no repeats | `MealAPI.swift`, `SearchView.swift` | 2 |
| Saved favorite model | `SavedData.swift` | 2 |
| Favorites screen | `FavoritesView.swift` | 3 |
| Cook with what I have: API calls | `MealAPI.swift` | 2 |
| Cook with what I have: rank the best matches, results screen | `PantryResultsView.swift` | 4 |
| **Must-have total** | | **30** |
| Extra: Filter by country | `MealAPI.swift`, `SearchView.swift` | 4 |
| **Total** | | **34** |

### Het Pipaliya: Recipe details, Meal Plan, Shopping List and My Kitchen

| Task | Files | Hours |
|------|-------|-------|
| Recipe details screen | `RecipeDetailView.swift` | 5 |
| Shared row and photo views | `RecipeRow.swift` | 2 |
| YouTube video link | `RecipeDetailView.swift` | 1 |
| Heart button (save and unsave) | `RecipeDetailView.swift` | 2 |
| Meal plan and shopping item models | `SavedData.swift` | 2 |
| "Plan" button (pick a day) | `RecipeDetailView.swift` | 2 |
| Meal plan screen | `MealPlanView.swift` | 5 |
| "Shop" button (no repeats) | `RecipeDetailView.swift` | 2 |
| Shopping list screen | `ShoppingListView.swift` | 4 |
| My Kitchen food model | `SavedData.swift` | 1 |
| My Kitchen screen (add food, suggestions, Find button) | `PantryView.swift` | 5 |
| **Must-have total** | | **31** |
| Extra: My notes and rating | `SavedData.swift`, `RecipeDetailView.swift` | 4 |
| **Total** | | **35** |

### Both of us

| Task | Hours |
|------|-------|
| Project setup and the tab bar | 1 |
| Testing on a phone and fixing bugs | 2 each |
| README and wireframes | 1 each |
| If we have time: Share a recipe | 2 |

---

## How the code is set up

```
RecipeFinder/
├── RecipeFinderApp.swift       The app starts here
├── ContentView.swift           The tab bar with 5 tabs
├── Models/
│   ├── Meal.swift              A recipe from the internet
│   └── SavedData.swift         Things saved on the phone
├── Networking/
│   └── MealAPI.swift           Talks to the recipe website
└── Views/
    ├── SearchView.swift        Search and categories
    ├── RecipeDetailView.swift  One recipe, with Save / Plan / Shop
    ├── PantryView.swift        My Kitchen
    ├── PantryResultsView.swift Recipes I can make
    ├── FavoritesView.swift     Saved recipes
    ├── MealPlanView.swift      The week
    ├── ShoppingListView.swift  Shopping list
    └── RecipeRow.swift         Small shared views
```

**How it works:**
- **Getting recipes:** `MealAPI` downloads recipes from the website, turns them into `Meal` objects, and the screens show them.
- **All recipes:** the free website can't send every recipe at once, so we ask for recipes starting with a, then b, all the way to z. We keep the list, so tapping **All** again is instant.
- **Cook with what I have:** the website can only search one food at a time, so we search each food, count how many of your foods each recipe uses, and put the best matches first.
- **Saving:** favorites, the meal plan, the shopping list and My Kitchen are saved on the phone with SwiftData, so they are still there after you close the app.

**What we used:**
- **SwiftUI** for the screens
- **SwiftData** to save data on the phone
- **URLSession with async/await** to download data
- **TheMealDB** (free, no account needed) for recipes and photos

---

## How to run it

1. Use **Xcode 16 or newer**. The app needs **iOS 17 or newer**.
2. Download this repo and open `RecipeFinder.xcodeproj`.
3. At the top of Xcode, pick an **iPhone simulator** (not "Any iOS Device").
4. Press **Run** (⌘R).

You don't need an API key or an account.

---

## Credits

- **Recipes and photos:** [TheMealDB](https://www.themealdb.com). We use their free test key `1`, which is allowed for learning and school projects.
- **Icons:** Apple SF Symbols.
- **AI help:** We used Claude (Anthropic) to help with the starter code, the wireframes and the first draft of this README. We read and understand all of the code, and we build the rest of the features ourselves.
