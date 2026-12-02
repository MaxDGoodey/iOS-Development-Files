//
//  ContentView.swift
//  Animations Lab
//
//  Created by Max Goodey on 11/13/26.
//

import SwiftUI

struct CountdownModifier: ViewModifier {
    let amount: Double
    
    func body(content: Content) -> some View {
        content.blur(radius: amount)
    }
}

extension AnyTransition {
    static var countdown: AnyTransition {
        .modifier(
            active: CountdownModifier(amount: 20),
            identity: CountdownModifier(amount: 0)
        )
    }
}

struct ContentView: View {
    @Namespace var playerAnimation
    var titleText: String
    @State var gameStarted = false
    @State var isMuted = false
    @State var countdownStep = 4
    @State var isPulsing = false
    
    var body: some View {
        Text("")
            .navigationTitle(titleText)
        VStack {
            HStack {
                PlayerSpotView(
                    isActive: countdownStep == 3,
                    systemImage: "person.fill",
                    namespace: playerAnimation
                )
                
                Spacer()
                
                PlayerSpotView(
                    isActive: countdownStep == 2,
                    systemImage: "person.2.fill",
                    namespace: playerAnimation
                )
                
                Spacer()
                
                PlayerSpotView(
                    isActive: countdownStep == 1,
                    systemImage: "person.3.fill",
                    namespace: playerAnimation
                )
            }
            
            PlayerSpotView(
                isActive: countdownStep == 0,
                systemImage: "trophy.fill",
                namespace: playerAnimation
            )
            
            ZStack {
                switch countdownStep {
                case 3:
                    Text("3")
                        .transition(.asymmetric(insertion: .countdown.combined(with: .scale(scale: 3)), removal: .opacity))
                case 2:
                    Text("2")
                        .transition(.asymmetric(insertion: .countdown.combined(with: .scale(scale: 3)), removal: .opacity))
                case 1:
                    Text("1")
                        .transition(.asymmetric(insertion: .countdown.combined(with: .scale(scale: 3)), removal: .opacity))
                case 0:
                    Text("GO!")
                        .transition(.scale(scale: 0.2).combined(with: .opacity))
                default:
                    Text("")
                }
            }
            
            Text("Countdown")
                .font(.title)
                .scaleEffect(gameStarted ? 3 : 1)
                .padding()
            
            Image(systemName: "gamecontroller.fill")
                .rotationEffect(.degrees(gameStarted ? 360 : 0))
            
            Button("Start Game") {
                withAnimation(.easeInOut(duration: 1)) {
                    gameStarted = true
                    countdownStep = 3
                }
                withAnimation(.easeInOut(duration: 1).delay(1)) {
                    countdownStep = 2
                }
                withAnimation(.easeInOut(duration:  1).delay(2)) {
                    countdownStep = 1
                }
                withAnimation(.bouncy(duration: 1, extraBounce: 0.2).delay(3)) {
                    countdownStep = 0
                }
            }
            .scaleEffect(isPulsing ? 1.1 : 1)
            .onAppear {
                withAnimation(.easeOut(duration: 0.3).repeatForever(autoreverses: true)) {
                    isPulsing = true
                }
            }
            .opacity(gameStarted ? 0 : 1)
            
            Button("Back") {
                gameStarted = false
                countdownStep = 4
            }
            .foregroundStyle(gameStarted ? .red : .gray)
            
            Image(systemName: "speaker.wave.2.fill")
                .opacity(isMuted ? 0.3 : 1)
                .scaleEffect(isMuted ? 0.8 : 1)
                .animation(.easeIn, value: isMuted)
            
            Button("Sound") {
                isMuted.toggle()
            }
        }
    }
}

struct Level: Identifiable, Hashable {
    var id = UUID()
    var name: String
    var symbol: String
}

struct LevelListScreen: View {
    @Namespace var zoom
    
    var levels = [
        Level(name: "game 1", symbol: "triangle.fill"),
        Level(name: "game 2", symbol: "person.fill"),
        Level(name: "game 3", symbol: "circle.fill")
    ]
    
    var body: some View {
        NavigationStack {
            List(levels) { level in
                NavigationLink {
                    ContentView(titleText: level.name)
                        .navigationTransition(
                            .zoom(sourceID: level.id, in: zoom)
                        )
                } label: {
                    HStack {
                        Text(level.name)
                        Image(systemName: level.symbol)
                    }
                    .matchedTransitionSource(id: level.id, in: zoom)
                }
            }
        }
    }
}

struct PlayerSpotView: View {
    let isActive: Bool
    let systemImage: String
    let namespace: Namespace.ID
    
    var body: some View {
        ZStack {
            Color.clear
                .frame(width: 44, height: 44)
            
            if isActive {
                Image(systemName: systemImage)
                    .matchedGeometryEffect(id: "playerIcon", in: namespace)
            }
        }
    }
}

#Preview {
    LevelListScreen()
}
