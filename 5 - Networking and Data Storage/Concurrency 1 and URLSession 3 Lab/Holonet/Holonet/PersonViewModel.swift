//
//  PersonViewModel.swift
//  Holonet
//
//  Created by Max Goodey on 12/6/26.
//

import SwiftUI

enum PersonState {
    case loading
    case loaded(PersonDetails)
    case failed(String)
}

@MainActor
@Observable
class PersonViewModel {
    var state: PersonState = .loading
    var currentID = 1
    private let service = SWAPIService()
    
    func loadPerson() async {
        let startTime = Date()
        state = .loading
        do {
            var person = try await service.fetchPerson(id: currentID)
            async let homeworld = service.fetchPlanet(from: person.homeworld)
            async let film = service.fetchFilm(from: person.films[0])
            state = try await .loaded(PersonDetails(person: person, homeworld: homeworld, firstFilm: film))
            print("Loaded in \(Date().timeIntervalSince(startTime)) seconds")
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
    
    func loadNextPerson() async {
        currentID += 1
        await loadPerson()
    }
}

struct PersonDetails {
    let person: Person
    let homeworld: Planet
    let firstFilm: Film
}
