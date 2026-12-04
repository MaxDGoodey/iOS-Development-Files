//
//  Error.swift
//  Meal Finder
//
//  Created by Max Goodey on 12/3/26.
//
import SwiftUI

@Observable
class CategoryListViewModel {
    var state: CategoryListState = .loading
    var categories: [MealCategory] = []
    
    func loadCategories() async {
        state = .loading
        var categoriesURL = URL(string: "https://www.themealdb.com/api/json/v1/1/categories.php")!
        do {
            var (data, response) = try await URLSession.shared.data(from: categoriesURL)
            guard let httpResponse = response as? HTTPURLResponse else {
                print("Invalid response type")
                return
            }
            
            guard httpResponse.statusCode == 200 else {
                throw NetworkError.badStatusCode(code: httpResponse.statusCode)
            }
            
            let mealCategories = try JSONDecoder().decode(CategoryListResponse.self, from: data)
            
            state = .loaded(mealCategories.categories)
            categories = mealCategories.categories
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
