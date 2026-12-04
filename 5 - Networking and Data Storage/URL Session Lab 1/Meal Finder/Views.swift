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
    @State private var viewModel = CategoryListViewModel()
    
    var body: some View {
        NavigationStack {
            switch viewModel.state {
            case .loaded:
                List(viewModel.categories, id: \.idCategory) { category in
                    HStack {
                        AsyncImage(url: URL(string: category.strCategoryThumb)) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                            case .success(let image):
                                image.resizable().scaledToFit()
                            case .failure:
                                Image(systemName: "photo")
                            @unknown default:
                                EmptyView()
                            }
                        }
                        .frame(width: 60, height: 60)
                        Text(category.strCategory)
                            .font(.headline)
                        Text(category.strCategoryDescription)
                            .font(.caption)
                            .lineLimit(2)
                    }
                }
                .navigationTitle("Categories")
            case .loading:
                ProgressView()
            case .failed:
                Button("Try again") {
                    Task {
                        await viewModel.loadCategories()
                    }
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .task {
            await viewModel.loadCategories()
        }
    }
}

#Preview {
    ContentView()
}
