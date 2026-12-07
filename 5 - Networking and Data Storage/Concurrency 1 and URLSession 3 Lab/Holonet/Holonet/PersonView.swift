//
//  PersonView.swift
//  Holonet
//

import SwiftUI

struct PersonView: View {
    @State private var viewModel = PersonViewModel()

    var body: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Loading...")
        case .loaded(let personDetails):
            NavigationStack {
                VStack(spacing: 16) {
                    Text(personDetails.person.name)
                            .font(.largeTitle)
                            .bold()
                    Text("Height: \(personDetails.person.height) cm")
                    Text("Mass: \(personDetails.person.mass) kg")
                    Text("Hair: \(personDetails.person.hairColor)")
                    Text("Born: \(personDetails.person.birthYear)")
                    Text("Homeworld: \(personDetails.homeworld.name) (\(personDetails.homeworld.climate))")
                    Text("First film: \(personDetails.firstFilm.title) (\(personDetails.firstFilm.releaseDate))")
                }
                .navigationTitle("Holonet")
            }
        case .failed(let error):
            Text(error)
                .foregroundStyle(.red)
        }
        Text("Person \(viewModel.currentID)")
            .task {
                await viewModel.loadPerson()
            }
        Text("Requests: \(viewModel.requestCount)")
        Button("Next Person") {
            Task {
                await viewModel.loadNextPerson()
            }
        }
        .buttonStyle(.borderedProminent)
    }
}

#Preview {
    PersonView()
}
