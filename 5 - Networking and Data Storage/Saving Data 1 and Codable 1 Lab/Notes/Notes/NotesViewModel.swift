//
//  NotesViewModel.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import SwiftUI

@Observable
class NotesViewModel {
    var notes: [Note] = Note.sampleNotes {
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
            var encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            var notesData = try encoder.encode(notes)
            UserDefaults.standard.set(notesData, forKey: SettingsKey.savedNotes)
            if let printMessage = String(data: notesData, encoding: .utf8) {
                print(printMessage)
            }
        } catch {
            print("Couldn't save notes, \(error)")
        }
    }
    
    func loadNotes() {
        let noteData = UserDefaults.standard.data(forKey: SettingsKey.savedNotes)
        
        guard let noteData else {
            return
        }
        
        do {
            var decodedData = try JSONDecoder().decode([Note].self, from: noteData)
            notes = decodedData
        } catch {
            print("Couldn't load notes, \(error)")
        }
    }
    
    init() {
        loadNotes()
    }
}
