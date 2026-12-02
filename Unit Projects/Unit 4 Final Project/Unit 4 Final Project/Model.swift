import SwiftUI

enum ScoreDirection: String, CaseIterable, Identifiable {
    case highest = "Highest"
    case lowest = "Lowest"

    var id: String { rawValue }

    func isBefore(_ first: Int, _ second: Int) -> Bool {
        self == .highest ? first > second : first < second
    }
}

struct Player: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var icon: String
    var score = 0
}
