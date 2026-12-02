import SwiftUI

struct GamesListView: View {
    @State private var viewModel = GamesListViewModel()
    @State private var showingNewGame = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.games) { game in
                    NavigationLink {
                        ScoreboardView(game: game)
                    } label: {
                        GameRow(game: game)
                    }
                }
                .onDelete { offsets in
                    withAnimation { viewModel.deleteGames(at: offsets) }
                }
                .onMove(perform: viewModel.moveGames)
            }
            .overlay {
                if viewModel.games.isEmpty {
                    ContentUnavailableView("No Games", systemImage: "gamecontroller",
                                           description: Text("Tap + to start a game."))
                }
            }
            .navigationTitle("Games")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) { EditButton() }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Game", systemImage: "plus") { showingNewGame = true }
                }
            }
            .sheet(isPresented: $showingNewGame) {
                GameSettingsView(defaultName: viewModel.nextDefaultName) { game in
                    withAnimation { viewModel.add(game) }
                }
            }
        }
    }
}

struct GameRow: View {
    let game: GameViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(game.name).font(.headline)
            Text(game.statusText)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}


struct GameSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: GameSettingsViewModel
    @State private var showingAddPlayer = false
    let onSave: (GameViewModel) -> Void

    init(defaultName: String, onSave: @escaping (GameViewModel) -> Void) {
        _viewModel = State(initialValue: GameSettingsViewModel(defaultName: defaultName))
        self.onSave = onSave
    }

    var body: some View {
        @Bindable var vm = viewModel

        NavigationStack {
            Form {
                Section("Name") {
                    TextField("Game name", text: $vm.name)
                }
                Section("Rules") {
                    Picker("Sort players by", selection: $vm.sortDirection) {
                        ForEach(ScoreDirection.allCases) { Text($0.rawValue + " score").tag($0) }
                    }
                    Picker("Winner has", selection: $vm.winDirection) {
                        ForEach(ScoreDirection.allCases) { Text($0.rawValue + " score").tag($0) }
                    }
                }
                Section("Players") {
                    ForEach(viewModel.players) { player in
                        Label(player.name, systemImage: player.icon)
                            .transition(.slide)
                    }
                    .onDelete { offsets in
                        withAnimation { viewModel.deletePlayers(at: offsets) }
                    }

                    Button("Add Player", systemImage: "person.badge.plus") { showingAddPlayer = true }
                        .buttonStyle(PrimaryButtonStyle())
                        .listRowBackground(Color.clear)
                }
            }
            .navigationTitle("New Game")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(viewModel.makeGame())
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showingAddPlayer) {
                AddPlayerView { player in
                    withAnimation { viewModel.addPlayer(player) }
                }
            }
        }
    }
}


struct AddPlayerView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = AddPlayerViewModel()
    @Namespace private var selectionNamespace
    let onAdd: (Player) -> Void

    private let columns = [GridItem(.adaptive(minimum: 60), spacing: 12)]

    var body: some View {
        @Bindable var vm = viewModel

        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    TextField("Player name", text: $vm.name)
                        .textFieldStyle(.roundedBorder)

                    Text("Choose an icon").font(.headline)

                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(viewModel.icons, id: \.self) { icon in
                            iconCell(icon)
                        }
                    }

                    Button("Add Player") {
                        onAdd(viewModel.makePlayer())
                        dismiss()
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(!viewModel.canAdd)
                }
                .padding()
            }
            .navigationTitle("New Player")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
            }
        }
    }

    func iconCell(_ icon: String) -> some View {
        let isSelected = viewModel.selectedIcon == icon
        return Button {
            withAnimation(.spring(duration: 0.35)) { viewModel.selectedIcon = icon }
        } label: {
            ZStack {
                Circle().fill(Color(.secondarySystemBackground))
                if isSelected {
                    Circle()
                        .fill(Color.accentColor)
                        .matchedGeometryEffect(id: "selection", in: selectionNamespace)
                }
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(isSelected ? .white : .primary)
            }
            .frame(width: 60, height: 60)
        }
        .buttonStyle(.plain)
    }
}

struct ScoreboardView: View {
    let game: GameViewModel
    @State private var showingAddPlayer = false
    @Namespace private var crownNamespace

    var body: some View {
        List {
            ForEach(game.sortedPlayers) { player in
                PlayerRow(player: player,
                          hasCrown: game.crownHolderID == player.id,
                          crownNamespace: crownNamespace) { newScore in
                    withAnimation(.spring(duration: 0.4)) {
                        game.setScore(newScore, for: player.id)
                    }
                }
                .transition(.slide)
            }
            .onDelete { offsets in
                let ids = offsets.map { game.sortedPlayers[$0].id }
                withAnimation { game.removePlayers(ids: ids) }
            }
        }
        .overlay {
            if game.players.isEmpty {
                ContentUnavailableView("No Players", systemImage: "person.3",
                                       description: Text("Tap + to add a player."))
            }
        }
        .navigationTitle(game.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                EditButton()
                Button("Add Player", systemImage: "plus") { showingAddPlayer = true }
            }
        }
        .sheet(isPresented: $showingAddPlayer) {
            AddPlayerView { player in
                withAnimation(.spring(duration: 0.4)) { game.addPlayer(player) }
            }
        }
    }
}

struct PlayerRow: View {
    let player: Player
    let hasCrown: Bool
    let crownNamespace: Namespace.ID
    let onScoreChange: (Int) -> Void

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: player.icon)
                .font(.title2)
                .frame(width: 32)
            Text(player.name)
            if hasCrown {
                Image(systemName: "crown.fill")
                    .foregroundStyle(.yellow)
                    .matchedGeometryEffect(id: "crown", in: crownNamespace)
            }
            Spacer()
            Stepper("Score", value: Binding(get: { player.score }, set: onScoreChange))
                .labelsHidden()
            Text("\(player.score)")
                .font(.title3.monospacedDigit().bold())
                .frame(minWidth: 40, alignment: .trailing)
        }
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(isEnabled ? Color.accentColor : Color.gray,
                        in: RoundedRectangle(cornerRadius: 12))
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    GamesListView()
}
