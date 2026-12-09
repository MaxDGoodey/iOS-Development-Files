//
//  Journal.swift
//  SwiftData lab 2
//
//  Created by Max Goodey on 12/9/26.
//

import SwiftUI
import SwiftData

@Model
final class Journal {
    var id: UUID
    var createdAt: Date
    var updatedAt: Date
    var title: String
    @Relationship(deleteRule: .cascade, inverse: \Entry.journal) var entries = [Entry]()
    
    init(title: String, entries: [Entry] = [Entry]()) {
        self.id = UUID()
        self.createdAt = Date()
        self.updatedAt = Date()
        self.title = title
        self.entries = entries
    }
}

