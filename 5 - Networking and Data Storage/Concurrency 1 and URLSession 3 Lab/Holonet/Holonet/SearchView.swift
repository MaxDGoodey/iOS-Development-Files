//
//  SearchView.swift
//  Holonet
//
//  Created by Max Goodey on 12/3/26.
//

import SwiftUI

struct SearchView: View {
    @State private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.results) { result in
                VStack {
                    Text(result.name)
                    Text(result.birthYear)
                        .foregroundStyle(.secondary)
                }
            }
            if !viewModel.message.isEmpty {
                Text(viewModel.message)
            }
        }
        .searchable(text: $viewModel.searchText)
        .onChange(of: viewModel.searchText) {
            viewModel.searchTextChanged()
        }
        .navigationTitle("Search")
    }
}

#Preview {
    SearchView()
}
