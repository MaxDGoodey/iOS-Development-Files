//
//  SearchHistory.swift
//  Holonet
//
//  Created by Max Goodey on 12/7/26.
//

import SwiftUI

struct SearchHistory {
    var searches: [String] = []
}

actor SearchHistoryStore {
    var savedSearches: [String] = []

    func save(_ history: SearchHistory) {
        savedSearches = history.searches
    }
}
