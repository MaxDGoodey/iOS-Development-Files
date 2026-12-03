//  🏔️ MTECH Code Challenge IS15: "Reverse Alphabetical"
//  Concept: Practice manipulating arrays; learn basic built-in Swift methods that you'll use every day

//  Instructions:
    //  Alphabetically reverse sort an array of strings.

//  Examples:
    //  Input: ["Bob", "Jill", "Sally"], Output: ["Sally", "Jill", "Bob"]
    //  Input: ["Vern", "Gidget", "Zeb"], Output: ["Zeb", "Vern", "Gidget"]

//  ⌺ Black Diamond Challenge:
    //  Create another function. This time, sort every word's letters reverse alphabetically, then sort all words in the array. You do not need to retain the case of the characters.
    //  Input: ["Bob", "Jill", "Sally"]
    //  Output: ["llji", "obb", "yslla"]

import Foundation

func reverseItems(_ list: [String]) -> [String] {
    return list.sorted(by: >)
}

print(reverseItems(["Bob", "Jill", "Sally"]))

func reverseLetters(_ list: [String]) -> [String] {
    var newList: [String] = []
    for item in list {
        newList.append(String(item.lowercased().sorted(by: >)))
    }
    return newList.sorted(by: <)
}

print(reverseLetters(["Bob", "Jill", "Sally"]))
