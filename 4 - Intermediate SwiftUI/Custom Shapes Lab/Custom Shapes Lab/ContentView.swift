//
//  ContentView.swift
//  Custom Shapes Lab
//
//  Created by Max Goodey on 11/18/26.
//

import SwiftUI

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

struct ContentView: View {
    @State var drawnAmount = 0.0
    
    var body: some View {
        Triangle()
            .fill(.red)
        Triangle()
            .stroke(style: StrokeStyle(
                lineWidth: 20,
                lineCap: .round
            ))
            .trim(from: 0, to: drawnAmount)
        Triangle()
            .frame(width: 20, height: 100)
        Button("Draw triangle") {
            withAnimation(.bouncy(duration: 2)) {
                drawnAmount = 1
            }
        }
        Button("Remove Triangle") {
            drawnAmount = 0
        }
    }
}

#Preview {
    ContentView()
}
