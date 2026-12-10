//
//  Models.swift
//  Working with a REST API lab
//
//  Created by Max Goodey on 12/10/26.
//

import SwiftUI

struct CategoryResponse: Codable {
    let categories: [String]
}

struct MenuResponse: Codable {
    let items: [MenuItem]
}

struct MenuItem: Codable, Hashable {
    let id: Int
    let name: String
    let detailText: String
    let price: Double
    let category: String
    let imageURL: URL

    enum CodingKeys: String, CodingKey {
        case id, name, price, category
        case detailText = "description"
        case imageURL = "image_url"
    }
}

enum CategoryListState {
    case loading
    case loaded([String])
    case failed(String)
}

@MainActor @Observable
class CategoryListViewModel {
    var state: CategoryListState = .loading
    
    func loadCategories() async {
        do {
            let (data, response) = try! await URLSession.shared.data(from: URL(string: "http://localhost:8080/categories")!)
            
            if let response = response as? HTTPURLResponse, response.statusCode != 200 {
                state = .failed("Bad response")
                return
            }
            
            let categoryList = try JSONDecoder().decode(CategoryResponse.self, from: data)
            state = .loaded(categoryList.categories)
        } catch {
            state = .failed("Couldn't decode")
        }
    }
}

enum MenuListState {
    case loading
    case loaded([MenuItem])
    case failed(String)
}

@MainActor @Observable
class MenuListViewModel {
    var state: MenuListState = .loading
    
    func loadMenu(category: String) async {
        do {
            let components = URLComponents(url: URL(string: "http://localhost:8080/menu?category=\(category)")!, resolvingAgainstBaseURL: false)
            
            let (data, response) = try await URLSession.shared.data(from: components!.url!)
            
            if let response = response as? HTTPURLResponse, response.statusCode != 200 {
                state = .failed("Bad response")
                return
            }
            
            let menu = try JSONDecoder().decode(MenuResponse.self, from: data)
            state = .loaded(menu.items)
        } catch {
            state = .failed("Couldn't decode")
        }
    }
}
