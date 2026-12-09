//
//  Entry.swift
//  SwiftData lab 2
//
//  Created by Max Goodey on 12/8/26.
//

import SwiftUI
import SwiftData

@Model
final class Entry {
    var id: UUID
    var title: String
    var body: String
    var createdAt: Date
    var updatedAt: Date
    var journal: Journal?

    init(title: String = "", body: String = "", journal: Journal?) {
        self.id = UUID()
        self.title = title
        self.body = body
        self.createdAt = Date()
        self.updatedAt = Date()
        self.journal = journal
    }
}
