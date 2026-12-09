//
//  RecipeRow.swift
//  RecipeFinder
//
//  Small pieces of UI that several screens share.
//

import SwiftUI

/// One row in a list: a small photo, the recipe name, and a gray line under it.
/// Used on the Search, Favorites and Meal Plan screens.
struct RecipeRow: View {
    let name: String
    let imageURL: String
    var subtitle: String = ""   // optional: leave it out to show no gray line

    var body: some View {
        HStack(spacing: 12) {
            RecipeImage(url: imageURL)
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.headline)

                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

/// Downloads a photo from the internet and shows it.
/// Shows a gray box with a fork and knife while it is loading.
struct RecipeImage: View {
    let url: String

    var body: some View {
        AsyncImage(url: URL(string: url)) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            Rectangle()
                .fill(Color.gray.opacity(0.2))
                .overlay {
                    Image(systemName: "fork.knife")
                        .foregroundStyle(Color.gray)
                }
        }
    }
}

#Preview {
    List {
        RecipeRow(name: "Teriyaki Chicken Casserole",
                  imageURL: "https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg",
                  subtitle: "Chicken")
        RecipeRow(name: "No photo yet", imageURL: "")
    }
}
