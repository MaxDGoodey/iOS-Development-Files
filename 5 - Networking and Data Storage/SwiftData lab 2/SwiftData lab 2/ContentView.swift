//
//  ContentView.swift
//  SwiftData lab 2
//
//  Created by Max Goodey on 12/8/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Entry.createdAt, order: .reverse) private var entries: [Entry]

    @State private var showingAddSheet = false
    @State private var entryToEdit: Entry?

    var body: some View {
        NavigationStack {
            List {
                ForEach(entries) { entry in
                    Button {
                        entryToEdit = entry
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(entry.title.isEmpty ? "Untitled" : entry.title)
                                .font(.headline)
                            Text(entry.createdAt.formatted(.relative(presentation: .named)))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .tint(.primary)
                }
                .onDelete(perform: deleteEntries)
            }
            .navigationTitle("Journal")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem() {
                    EditButton()
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddEditEntryView()
            }
            .sheet(item: $entryToEdit) { entry in
                AddEditEntryView(entry: entry)
            }
        }
    }

    private func deleteEntries(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(entries[index])
        }
        try? modelContext.save()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Entry.self, inMemory: true)
}
