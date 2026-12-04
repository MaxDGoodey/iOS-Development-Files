//
//  MealCategory.swift
//  Meal Finder
//
//  Created by Max Goodey on 12/3/26.
//

import SwiftUI

struct MealCategory: Codable {
    let idCategory: String
    let strCategory: String
    let strCategoryThumb: String
    let strCategoryDescription: String
}

struct CategoryListResponse: Codable {
    let categories: [MealCategory]
}

enum NetworkError: Error, LocalizedError {
    case badStatusCode(code: Int)
    
    var errorDescription: String? {
        switch self {
        case .badStatusCode(let code):
            "The server returned with error \(code)"
        }
    }
}

enum CategoryListState {
    case loading
    case loaded([MealCategory])
    case failed(String)
}
