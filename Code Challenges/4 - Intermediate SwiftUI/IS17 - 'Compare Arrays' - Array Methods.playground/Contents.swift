//  🏔️ MTECH Code Challenge IS17: "Compare Arrays"
//  Concept: Practice manipulating arrays; learn basic built-in Swift methods that you'll use every day

//  Instructions:
    // Write a function that takes in two arrays of Strings.
    //  This function should keep track of which elements in either array do not also appear in the other array.
    //  Return a new array of those unique elements

//  Examples:
    //  Input: 
        //  array1: ["Monday", "Tuesday", "Wednesday"], array2: ["Wednesday", "Friday", "Saturday"]
    //  Output:
        //  ["Monday", "Tuesday", "Friday", "Saturday"]

//  ⌺ Black Diamond Challenge:
    //  In another function, return only the items that occur in both arrays.
    //  In another function, use sets to accomplish the same goal.

import Foundation

func compareArrays(_ array1: [String], and array2: [String]) -> [String] {
    var newArray: Array<String> = []
    
    for index in array1 {
        if array2.contains(index) {
            continue
        }
        newArray.append(index)
    }
    
    for index in array2 {
        if array1.contains(index) {
            continue
        }
        newArray.append(index)
    }
    
    return newArray
}

print(compareArrays(["Monday", "Tuesday", "Wednesday"], and: ["Wednesday", "Friday", "Saturday"]))
