//
//  AddEditEntryView.swift
//  SwiftData lab 2
//
//  Created by Max Goodey on 12/8/26.
//

import SwiftUI
import SwiftData

struct AddEditEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let entry: Entry?

    @State private var title: String
    @State private var bodyText: String

    init(entry: Entry? = nil) {
        self.entry = entry
        _title = State(initialValue: entry?.title ?? "")
        _bodyText = State(initialValue: entry?.body ?? "")
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Title") {
                    TextField("Title", text: $title)
                }
                Section("Entry") {
                    TextEditor(text: $bodyText)
                        .frame(minHeight: 200)
                }
            }
            .navigationTitle(entry == nil ? "New Entry" : "Edit Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }

    private func save() {
        if let entry {
            entry.title = title
            entry.body = bodyText
            entry.updatedAt = Date()
        } else {
            let newEntry = Entry(title: title, body: bodyText)
            modelContext.insert(newEntry)
        }

        do {
            try modelContext.save()
        } catch {
            print("Failed to save: \(error)")
        }
        dismiss()
    }
}
