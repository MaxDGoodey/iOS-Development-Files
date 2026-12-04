//
//  SWAPIService.swift
//  Holonet
//

import Foundation

struct SWAPIService {
    let baseURL = "https://swapi.dev/api"
    
    // Part 2: Write fetchPerson(id:) here
    func fetchPerson(id: Int) async -> Person? {
        try? await Task.sleep(for: .seconds(1))
        guard let url = URL(string: "\(baseURL)/people/\(id)/") else {
            return nil
        }
        do {
            var (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                return nil
            }
            var decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            var person = try decoder.decode(Person.self, from: data)
            return person
        } catch {
            print(error)
            return nil
        }
    }
    
    func searchPeople(matching searchText: String) async -> [Person]? {
        guard var components = URLComponents(string: "\(baseURL)/people/") else {
            print("URL components not found")
            return nil
        }
        components.queryItems = [URLQueryItem(name: "search", value: searchText)]
        guard let url = components.url else {
            print("URL not found")
            return nil
        }
        var request = URLRequest(url: url)
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )
        do {
            var (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                print("Invalid code")
                return nil
            }
            var decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            var searchResponse = try decoder.decode(PeopleSearchResponse.self, from: data)
            print(searchResponse.results)
            return searchResponse.results
        } catch {
            print(error)
            return nil
        }
    }
}
