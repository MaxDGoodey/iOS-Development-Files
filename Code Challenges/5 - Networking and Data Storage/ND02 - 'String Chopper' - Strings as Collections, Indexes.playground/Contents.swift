//  🏔️ MTECH Code Challenge ND02: "String Chopper"
//  Concept: Practice using a string as a collection, evaluating and modifying it as needed

//  Instructions:
//  Create a function that accepts str and cases as parameters where the string is split into N distinct cases of equal length as shown below

//  Examples:
//  Input: splitNCases("Strengthened", 6), Output: ["St", "re", "ng", "th", "en", "ed"]
//  Input: splitNCases("Unscrupulous", 2), Output: ["Unscru", "pulous"]
//  Input: splitNCases("Flavorless", 1), Output: ["Flavorless"]

//  Notes:
//  If it's not possible to split the string as described, return nil.

//  ⌺ Black Diamond Challenge:
//  Write another function that will split the string even if it is not evenly divisible.
//  Input: splitNCasesUnevenly("Characters", 3), Output: ["Cha", "rac", "ters"]

import Foundation

func splitNCases(_ str: String, _ int: Int) -> [String]? {
    guard int > 0, str.count % int == 0, str.count > 0 else {
        return nil
    }
    
    var chunk = str.count / int
    var array: [String] = []
    var currentIndex = str.firstIndex(of: str.first!)!
    
    for _ in 0..<int {
        let nextIndex = str.index(currentIndex, offsetBy: chunk)
        array.append(String(str[currentIndex..<nextIndex]))
        currentIndex = nextIndex
    }
    
    return array
}

print(splitNCases("Strengthened", 6))
print(splitNCases("Flavorless", 1))
