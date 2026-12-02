import SwiftUI

@Observable
class GamesListViewModel {
    private(set) var games: [GameViewModel] = []

    var nextDefaultName: String { "Game \(games.count + 1)" }

    func add(_ game: GameViewModel) { games.append(game) }

    func deleteGames(at offsets: IndexSet) { games.remove(atOffsets: offsets) }

    func moveGames(from source: IndexSet, to destination: Int) {
        games.move(fromOffsets: source, toOffset: destination)
    }
}

@Observable
class GameViewModel: Identifiable {
    let id = UUID()
    let name: String
    let sortDirection: ScoreDirection
    let winDirection: ScoreDirection
    private(set) var players: [Player]

    init(name: String, sortDirection: ScoreDirection, winDirection: ScoreDirection, players: [Player]) {
        self.name = name
        self.sortDirection = sortDirection
        self.winDirection = winDirection
        self.players = players
    }

    var sortedPlayers: [Player] {
        players.sorted { sortDirection.isBefore($0.score, $1.score) }
    }

    var leaders: [Player] {
        guard let best = players.map(\.score).sorted(by: winDirection.isBefore).first else { return [] }
        return players.filter { $0.score == best }
    }

    var crownHolderID: Player.ID? {
        leaders.count == 1 && players.count > 1 ? leaders[0].id : nil
    }

    var statusText: String {
        guard !players.isEmpty else { return "No players yet" }
        let names = leaders.map(\.name).joined(separator: ", ")
        let score = leaders[0].score
        return leaders.count > 1 ? "Tied for lead: \(names) (\(score))" : "Winning: \(names) (\(score))"
    }

    func addPlayer(_ player: Player) { players.append(player) }

    func setScore(_ score: Int, for id: Player.ID) {
        guard let index = players.firstIndex(where: { $0.id == id }) else { return }
        players[index].score = score
    }

    func removePlayers(ids: [Player.ID]) { players.removeAll { ids.contains($0.id) } }
}


@Observable
class GameSettingsViewModel {
    var name: String
    var sortDirection: ScoreDirection = .highest
    var winDirection: ScoreDirection = .highest
    private(set) var players: [Player] = []

    init(defaultName: String) { name = defaultName }

    func addPlayer(_ player: Player) { players.append(player) }

    func deletePlayers(at offsets: IndexSet) { players.remove(atOffsets: offsets) }

    func makeGame() -> GameViewModel {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        return GameViewModel(name: trimmed.isEmpty ? "Untitled Game" : trimmed,
                             sortDirection: sortDirection,
                             winDirection: winDirection,
                             players: players)
    }
}


@Observable
class AddPlayerViewModel {
    var name = ""
    var selectedIcon = "gamecontroller.fill"

    let icons = [
        "gamecontroller.fill", "bolt.fill", "flame.fill", "star.fill", "shield.fill", "crown.fill",
        "scope", "target", "trophy.fill", "cloud.bolt.fill", "heart.fill", "hare.fill",
        "tortoise.fill", "moon.fill", "sun.max.fill", "leaf.fill", "pawprint.fill", "airplane"
    ]

    var canAdd: Bool { !name.trimmingCharacters(in: .whitespaces).isEmpty }

    func makePlayer() -> Player {
        Player(name: name.trimmingCharacters(in: .whitespaces), icon: selectedIcon)
    }
}
