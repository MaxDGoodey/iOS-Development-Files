//  🏔️ MTECH Code Challenge CS05: "#Bridges"
//  Concept: Practice applying unique evaluation requirements to a data collection (in this case, a string).

//  Instructions:
    //  Create a function that takes a string as input and returns an Int.
    //  The input string will represent a two-dimensional grid, composed of spaces and hashes (#).
    //  Create a function that returns the count of all bridges in a two-dimensional grid, with "/" representing a line break.
    //  A sequence in the input string is considered a "bridge" if:
        //  It connects from one end of the grid to the one opposite to it, vertically or horizontally.
        //  It is unobstructed.

// Example
    // Input:
    // "#########/#       #/#   #   #/#   #   #/#### ####/#   #   #/#   #   #/#       #/#########"
    
    //  Logic:
    //  In this case the number 4 is returned because, when mapped out, the string reveals four bridges that meet the requirements listed above, as shown here:
        
    /*  #########/
        #       #/
        #   #   #/
        #   #   #/
        #### ####/
        #   #   #/
        #   #   #/
        #       #/
        #########  */

    // Output: 4

//  Notes:
    //  Intersecting bridges can still count, as shown.
    //  Vertical bridges count as long as the requirements are met.

//  ⌺ Black Diamond Challenge:
    //  Modify your function to be able to identify a bridge made out of any characters, not just hash marks. Each bridge can only be constructed of one character, or else it doesn't count (i.e., "0000n0000" would not be a valid bridge.)

import Foundation

func howManyBridges(input: String) -> Int {
    // bridgecount declaration
    var bridgeCount = 0
    
    // Makes a collection of every row
    let rowStrings = input.split(separator: "/")
    
    guard let firstRow = rowStrings.first, !input.isEmpty else {
        return 0
    }
    
    // makes a grid of the entire thing to seperate each character
    let grid: [[Character]] = rowStrings.map { Array($0) }
    
    // for every row in the grid it checks if there is any empty characters and adds one to bridgecount if there isnt
    for row in grid {
        if !row.contains(" ") {
            bridgeCount += 1
        }
    }
    
    // counts the number of rows and columns
    let numberOfRows = rowStrings.count
    let numberOfColumns = firstRow.count
    
    for columnIndex in 0..<numberOfColumns {
        // makes sure it assumes there is a bridge before moving on
        var isVerticleBridge: Bool = true
        
        for rowIndex in 0..<numberOfRows {
            // checks every character in a column and if there is one without # then it breaks and moves on to the next column
            if grid[rowIndex][columnIndex] != "#" {
                isVerticleBridge = false
                break
            }
        }
        
        // if it doesnt break and is still a verticle bridge then it adds one to the bridge count
        if isVerticleBridge {
            bridgeCount += 1
        }
    }
    
    // returns the number of bridges
    return bridgeCount
}

print(howManyBridges(input: "#########/#       #/#   #   #/#   #   #/#### ####/#   #   #/#   #   #/#       #/#########"))
