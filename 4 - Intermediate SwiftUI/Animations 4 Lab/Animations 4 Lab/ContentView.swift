//
//  ContentView.swift
//  Animations 4 Lab
//
//  Created by Max Goodey on 12/2/26.
//

import SwiftUI

struct LoadingType: Identifiable {
    var id = UUID()
    var name: String
}

struct ContentView: View {
    @Namespace var zoom
    var loadingList = [
        LoadingType(name: "Loading Type 1"),
        LoadingType(name: "Loading Type 2"),
        LoadingType(name: "Loading Type 3")
    ]
    
    var body: some View {
        NavigationStack {
            List(loadingList) { page in
                NavigationLink {
                    LoadingView(title: page.name)
                        .navigationTransition(.zoom(sourceID: page.id, in: zoom))
                } label: {
                    Text(page.name)
                        .matchedTransitionSource(id: page.id, in: zoom)
                }
            }
        }
    }
}

struct BounceState {
    var verticalOffset: CGFloat = 0.0
}

struct LoadingView: View {
    var title: String
    @State var isAnimation = false
    @State var dotCount = 0
    
    var body: some View {
        Text("")
            .navigationTitle(title)
        Image(systemName: "volleyball")
            .onAppear {
                isAnimation = true
            }
            .symbolEffect(.rotate, isActive: isAnimation)
            .keyframeAnimator(initialValue: BounceState(), repeating: true) { view, value in
                view
                    .offset(y: value.verticalOffset)
            } keyframes: { _ in
                KeyframeTrack(\.verticalOffset) {
                    CubicKeyframe(-16, duration: 0.4)
                    SpringKeyframe(0, duration: 0.4)
                }
            }
        Text("Loading" + String(repeating: ".", count: dotCount))
            .font(.headline)
            .frame(width: 100, alignment: .leading)
            .task {
                while !Task.isCancelled {
                    try? await Task.sleep(for: .milliseconds(500))
                    withAnimation(.bouncy) {
                        dotCount = (dotCount + 1) % 4
                    }
                }
            }
    }
}

#Preview {
    ContentView()
}
