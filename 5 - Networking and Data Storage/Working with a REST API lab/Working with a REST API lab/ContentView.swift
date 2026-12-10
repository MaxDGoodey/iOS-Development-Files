//
//  ContentView.swift
//  Working with a REST API lab
//
//  Created by Max Goodey on 12/10/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Menu", systemImage: "list.bullet") {
                CategoryListView()
            }
            Tab("Your Order", systemImage: "bag") {
                Text("Coming in lab 2")
            }
        }
    }
}

struct CategoryListView: View {
    let viewModel = CategoryListViewModel()
    
    var body: some View {
        NavigationStack {
            switch viewModel.state {
            case .loading:
                ProgressView()
            case .loaded(let categories):
                List(categories, id: \.self) { category in
                    NavigationLink(category.capitalized, value: category)
                }
                .navigationDestination(for: String.self) { category in
                    MenuListView(category: category)
                }
            case .failed(let error):
                Text(error)
                Button("Try again") {
                    Task {
                        await viewModel.loadCategories()
                    }
                }
            }
        }
        .navigationTitle("Menu")
        .task {
            await viewModel.loadCategories()
        }
    }
}

struct MenuListView: View {
    let viewModel = MenuListViewModel()
    let category: String
    
    var body: some View {
        VStack {
            switch viewModel.state {
            case .loading:
                ProgressView()
            case .loaded(let menu):
                List(menu, id: \.self) { item in
                    NavigationLink(value: item) {
                        HStack {
                            AsyncImage(url: item.imageURL) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFit()
                                case .failure:
                                    Text("Couldn't fetch image")
                                @unknown default:
                                    Text("Couldn't fetch image")
                                }
                            }
                            .frame(width: 60, height: 60)
                            Text(item.name)
                            Text(item.price.formatted(.currency(code: "USD")))
                        }
                    }
                }
                .navigationDestination(for: MenuItem.self) { item in
                    MenuItemDetailView(item: item)
                }
            case.failed(let error):
                Text(error)
                Button("Try again") {
                    Task {
                        await viewModel.loadMenu(category: category)
                    }
                }
            }
        }
        .task {
            await viewModel.loadMenu(category: category)
        }
    }
}

struct MenuItemDetailView: View {
    let item: MenuItem
    
    var body: some View {
        VStack(spacing: 15) {
            AsyncImage(url: item.imageURL) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                case .failure:
                    Text("Couldn't fetch image")
                @unknown default:
                    Text("Couldn't fetch image")
                }
            }
            .frame(width: 300, height: 300)
            Text(item.name)
            Text(item.price.formatted(.currency(code: "USD")))
            Text(item.detailText)
            Button("Add to order") {
                
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ContentView()
}
