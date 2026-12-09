//
//  SwiftData_lab_2App.swift
//  SwiftData lab 2
//
//  Created by Max Goodey on 12/8/26.
//

import SwiftUI
import SwiftData

@main
struct SwiftData_lab_2App: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Journal.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            JournalsView()
        }
        .modelContainer(sharedModelContainer)
    }
}
