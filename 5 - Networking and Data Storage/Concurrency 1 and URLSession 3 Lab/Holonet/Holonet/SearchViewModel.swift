//
//  SearchViewModel.swift
//  Holonet
//
//  Created by Max Goodey on 12/7/26.
//

import SwiftUI

@MainActor
@Observable
class SearchViewModel {
    var searchText = ""
    var results: [Person] = []
    var message = "Search for a person by name."
    private var searchTask: Task<Void, Never>?
    private let service = SWAPIService(requestLog: RequestLog())
    
    func searchTextChanged() {
        searchTask?.cancel()
        searchTask = Task {
            await search(for: searchText)
        }
    }
    
    func search(for text: String) async {
        if text.isEmpty {
            results = []
            message = "Search for a person by name."
            return
        }
        do {
            try await Task.sleep(for: .milliseconds(500))
            print("Searching for: \(text)")
            var people = try await service.searchPeople(matching: text)
            try Task.checkCancellation()
            results = people
            if results.isEmpty {
                message = "No one found."
            } else {
                message = ""
            }
        } catch is CancellationError {
            print("Cancelled: \(text)")
        } catch {
            if Task.isCancelled == true {
                return
            }
            message = error.localizedDescription
        }
    }
}
