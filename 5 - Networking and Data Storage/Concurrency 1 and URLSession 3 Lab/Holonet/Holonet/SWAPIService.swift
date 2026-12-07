//
//  SWAPIService.swift
//  Holonet
//

import Foundation

struct SWAPIService {
    let baseURL = "https://swapi.dev/api"
    let requestLog: RequestLog
    
    // Part 2: Write fetchPerson(id:) here
    func fetchPerson(id: Int) async throws -> Person {
        try await Task.sleep(for: .seconds(1))
        guard let url = URL(string: "\(baseURL)/people/\(id)/") else {
            throw SWAPIError.badURL
        }
        await requestLog.recordRequest(to: url.absoluteString)
        var (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw SWAPIError.badURL
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }
        var decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        var person = try decoder.decode(Person.self, from: data)
        return person
    }
    
    func fetchPlanet(from urlString: String) async throws -> Planet {
        try await Task.sleep(for: .seconds(1))
        guard let url = URL(string: urlString) else {
            throw SWAPIError.badURL
        }
        await requestLog.recordRequest(to: url.absoluteString)
        var (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw SWAPIError.badURL
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }
        var decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        var planet = try decoder.decode(Planet.self, from: data)
        return planet
    }
    
    func fetchFilm(from urlString: String) async throws -> Film {
        try await Task.sleep(for: .seconds(1))
        guard let url = URL(string: urlString) else {
            throw SWAPIError.badURL
        }
        await requestLog.recordRequest(to: url.absoluteString)
        var (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw SWAPIError.badURL
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }
        var decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        var planet = try decoder.decode(Film.self, from: data)
        return planet
    }
    
    func searchPeople(matching searchText: String) async throws -> [Person] {
        guard var components = URLComponents(string: "\(baseURL)/people/") else {
            throw SWAPIError.badURL
        }
        components.queryItems = [URLQueryItem(name: "search", value: searchText)]
        guard let url = components.url else {
            throw SWAPIError.badURL
        }
        var request = URLRequest(url: url)
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )
        await requestLog.recordRequest(to: url.absoluteString)
        var (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw SWAPIError.badURL
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }
        var decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        var searchResponse = try decoder.decode(PeopleSearchResponse.self, from: data)
        print(searchResponse.results)
        return searchResponse.results
    }
}
