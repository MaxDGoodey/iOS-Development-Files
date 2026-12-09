//
//  ContentView.swift
//  SwiftData lab 2
//
//  Created by Max Goodey on 12/8/26.
//

import SwiftUI
import SwiftData

struct JournalsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Journal.createdAt, order: .reverse) private var journals: [Journal]
    @State var isShowingAddJournalView: Bool = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(journals) { journal in
                    NavigationLink(value: journal, label : {
                        HStack {
                            Text(journal.title)
                            Text(String(journal.entries.count))
                        }
                    })
                }
                .onDelete(perform: deleteJournals)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isShowingAddJournalView = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem() {
                    EditButton()
                }
            }
            .navigationTitle("Journals")
            .navigationDestination(for: Journal.self) { journal in
                EntriesView(journal: journal)
            }
            .sheet(isPresented: $isShowingAddJournalView) {
                AddJournalView()
            }
        }
    }
    
    private func deleteJournals(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(journals[index])
        }
    }
}

struct AddJournalView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State var title: String = ""
    
    var body: some View {
        TextField("Title:", text: $title)
        Button("Save") {
            let newJournal = Journal(title: title)
            modelContext.insert(newJournal)
            try? modelContext.save()
            dismiss()
        }
    }
}

struct EntriesView: View {
    @Environment(\.modelContext) private var modelContext
    var journal: Journal
    
    
    @State private var showingAddSheet = false
    @State private var entryToEdit: Entry?
    
    var body: some View {
        List {
            ForEach(journal.entries.sorted { $0.createdAt > $1.createdAt}) { entry in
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
        .navigationTitle(journal.title)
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
            AddEditEntryView(journal: journal)
        }
        .sheet(item: $entryToEdit) { entry in
            AddEditEntryView(journal: journal, entry: entry)
        }
        
    }
    
    private func deleteEntries(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(journal.entries.sorted { $0.createdAt > $1.createdAt}[index])
        }
        try? modelContext.save()
    }
}

#Preview {
    JournalsView()
        .modelContainer(for: Journal.self, inMemory: true)
}
