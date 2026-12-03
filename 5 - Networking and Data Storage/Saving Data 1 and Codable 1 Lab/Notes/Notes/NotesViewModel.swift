//
//  NotesViewModel.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

@Observable
class NotesViewModel {
    private let fileURL = URL.documentsDirectory.appending(path: "notes.json")
    
    var errorMessage = ""
    var isShowingError = false
    
    var notes: [Note] = [] {
        didSet {
            saveNotes()
        }
    }

    func addNote() {
        let newNote = Note(title: "New Note", body: "", lastUpdated: .now)
        notes.insert(newNote, at: 0)
    }

    func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
    
    func saveNotes() {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            let notesData = try encoder.encode(notes)
            try notesData.write(to: fileURL)
            if let printMessage = String(data: notesData, encoding: .utf8) {
                print(printMessage)
            }
        } catch {
            errorMessage = "Your notes couldn't be saved"
            isShowingError = true
            print("Couldn't save notes, \(error)")
        }
    }
    
    func loadNotes() {
        guard FileManager.default.fileExists(atPath: fileURL.path()) else {
               return
        }
        do {
            let noteData = try Data(contentsOf: fileURL)
            let decodedData = try JSONDecoder().decode([Note].self, from: noteData)
            notes = decodedData
        } catch {
            errorMessage = "Your notes couldn't be loaded"
            isShowingError = true
            print("Couldn't load notes, \(error)")
        }
    }
    
    init() {
        print(fileURL)
        loadNotes()
    }
}
