//  🏔️ MTECH Code Challenge SB11: "SF Symbol Lookup"
//  Concept: Practice modifying SF Symbol images' properties to see the range of options they have for improving your app's visual design.

//  Instructions:
    //  You have an app which displays a variety of SF Symbol icons. Already in place is a picker which chooses which symbol to display.
    //  Add an interface that allows you to change the following properties of SF Symbols:
        //  Scale
        //  Weight (Bold/Not bold)
        //  Rendering mode (Multicolor, Monochromatic, Heirarchical, Palette)
        //  Color/Palette (primary, secondary, and tertiary options)
            //  You can implement this however you like. Some ideas would be: - A ColorPicker, a Picker with hardcoded options, a Switch with 2 color options, etc.
        //  Variable coloring percentage
            //  Notice the variableValue parameter of the Image initalizer below and how it makes half the bars of the rainbow slightly transparent

    //  To see examples of how these options work, download and play with the SF Symbols app: 🔗https://devimages-cdn.apple.com/design/resources/download/SF-Symbols-5.1.dmg

import SwiftUI

struct ContentView: View {
    let symbolChoices = ["cloud.rainbow.half.fill", "apple.terminal.on.rectangle.fill", "badge.plus.radiowaves.right", "sun.rain.fill"]
    @State private var selectedSymbol: String = "cloud.rainbow.half.fill"
    @State var renderingModeIndex: Int = 0
    @State var symbolScale: Double = 1
    @State var weightIndex: Int = 5
    @State var colorIndex: Int = 0
    @State var colorPercentage: Double = 0.5
    var selectedWeight: Font.Weight {
        switch weightIndex {
        case 0:
            return .black
        case 1:
            return .bold
        case 2:
            return .heavy
        case 3:
            return .light
        case 4:
            return .medium
        case 5:
            return .regular
        case 6:
            return .semibold
        case 7:
            return .thin
        default:
            return .ultraLight
        }
    }
    var selectedRenderingMode: SymbolRenderingMode {
        switch renderingModeIndex {
        case 0:
            return .hierarchical
        case 1:
            return .monochrome
        case 2:
            return .multicolor
        default:
            return .palette
        }
    }
    var selectedColor: Color {
        switch colorIndex {
        case 0:
            return .black
        case 1:
            return .red
        case 2:
            return .orange
        case 3:
            return .yellow
        case 4:
            return .green
        case 5:
            return .blue
        default:
            return .indigo
        }
    }
    
    var body: some View {
        VStack {
            Picker("Select a Symbol", selection: $selectedSymbol) {
                ForEach(symbolChoices, id: \.self) { symbol in
                    Text(symbol).tag(symbol)
                }
            }
            .pickerStyle(WheelPickerStyle()) // Change this to your preferred style
            .padding()
            
            Text("Selected Symbol: \(selectedSymbol)")
                .font(.title)
                .padding()
            
            Image(systemName: selectedSymbol, variableValue: colorPercentage)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .padding()
                .scaleEffect(symbolScale)
                .fontWeight(selectedWeight)
                .symbolRenderingMode(selectedRenderingMode)
                .foregroundStyle(selectedColor)
            
            Stepper("Scale \(symbolScale)", onIncrement: {
                symbolScale += 0.25
            }, onDecrement: {
                symbolScale -= 0.25
            })
            
            Picker("Weight", selection: $weightIndex) {
                Text("Regular").tag(5)
                Text("Black").tag(0)
                Text("Bold").tag(1)
                Text("Heavy").tag(2)
                Text("Light").tag(3)
                Text("Medium").tag(4)
                Text("Semibold").tag(6)
                Text("Thin").tag(7)
                Text("Ultralight").tag(8)
            }
            
            Picker("Rendering Mode", selection: $renderingModeIndex) {
                Text("Hierarchical").tag(0)
                Text("Monochrome").tag(1)
                Text("Multicolor").tag(2)
                Text("Palette").tag(3)
            }
            
            Picker("Color", selection: $colorIndex) {
                Text("Black").tag(0)
                Text("Red").tag(1)
                Text("Orange").tag(2)
                Text("Yellow").tag(3)
                Text("Green").tag(4)
                Text("Blue").tag(5)
                Text("Violet").tag(6)
            }
            
            Stepper("Coloring percentage \(colorPercentage)", onIncrement: {
                colorPercentage += 0.1
            }, onDecrement: {
                colorPercentage -= 0.1
            })
        }
    }
}


#Preview {
    ContentView()
}
