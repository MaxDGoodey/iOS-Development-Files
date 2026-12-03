//
//  ContentView.swift
//  Meal Finder
//
//  Created by Max Goodey on 12/3/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        CategoryListView()
            
    }
}

struct CategoryListView: View {
    @State private var categories: [MealCategory] = []
    
    var body: some View {
        NavigationStack {
            List(categories, id: \.idCategory) { category in
                HStack {
                    Text(category.strCategory)
                        .font(.headline)
                    Text(category.strCategoryDescription)
                        .font(.caption)
                        .lineLimit(2)
                }
            }
            .navigationTitle("Categories")
            .task {
                var categoriesURL = URL(string: "https://www.themealdb.com/api/json/v1/1/categories.php")!
                do {
                    var (data, response) = try await URLSession.shared.data(from: categoriesURL)
                    guard let httpResponse = response as? HTTPURLResponse else {
                        print("Invalid response type")
                        return
                    }
                    
                    guard httpResponse.statusCode == 200 else {
                        print("Unexpected status code: \(httpResponse.statusCode)")
                        return
                    }
                    
                    let mealCategories = try JSONDecoder().decode(CategoryListResponse.self, from: data)
                    
                    categories = mealCategories.categories
                } catch {
                    print(error)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
