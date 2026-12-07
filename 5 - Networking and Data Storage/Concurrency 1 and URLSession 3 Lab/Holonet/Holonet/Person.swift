//
//  Person.swift
//  Holonet
//

import Foundation

// One person from https://swapi.dev/api/people/1/
// Every value from SWAPI is a String, even height and mass,
// because some people have "unknown" in those fields.
struct Person: Codable, Identifiable, Sendable {
    var name: String
    var height: String
    var mass: String
    var hairColor: String
    var birthYear: String
    var homeworld: String
    var films: [String]
    var url: String

    var id: String { url }
}

struct Planet: Codable, Sendable {
    let name: String
    let climate: String
    let population: String
}

struct Film: Codable, Sendable {
    let title: String
    let episodeId: Int
    let releaseDate: String
}

struct PeopleSearchResponse: Codable {
    let count: Int
    let next: String?
    let results: [Person]
}
