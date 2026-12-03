//
//  ContentView.swift
//  Theming Lab
//
//  Created by Max Goodey on 12/2/26.
//

import SwiftUI

struct Theme {
    static var cardBackground = Color("CardBackground")
    static var titleFont: Font = .title
    static var spacing: CGFloat = 15
}

struct ContentView: View {
    var body: some View {
        ZStack {
            Rectangle()
                .stroke()
                .frame(width: 300, height: 200)
                .background(Theme.cardBackground)
            VStack {
                Text("Title")
                    .font(Theme.titleFont)
                    .foregroundStyle(.primary)
                Text("Subtitle")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    ContentView()
}

#Preview {
    ContentView()
        .environment(\.colorScheme, .dark)
}
