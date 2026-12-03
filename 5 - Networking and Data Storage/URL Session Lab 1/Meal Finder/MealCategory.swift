//
//  MealCategory.swift
//  Meal Finder
//
//  Created by Max Goodey on 12/3/26.
//

struct MealCategory: Codable {
    let idCategory: String
    let strCategory: String
    let strCategoryThumb: String
    let strCategoryDescription: String
}

struct CategoryListResponse: Codable {
    let categories: [MealCategory]
}
