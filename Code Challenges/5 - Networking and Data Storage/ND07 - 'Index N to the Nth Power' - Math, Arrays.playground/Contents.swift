//  🏔️ MTECH Code Challenge ND07: "Index N to the Nth Power"
//  Concept: Practice manipulating data in an array using index subscripting; convert simple math into Swift code

//  Instructions:
    //  Create a function that accepts as input an array with positive numbers and a non-negative number N, and outputs an optional Int.
    //  You should return the N-th power of the element in the array with the index N.

//  Notes:
    //  If N is outside of the array, then return nil.
    //  Don't forget that the first element has the index 0.

//  Examples:
    //  Input: array = [1, 2, 3, 4] and N = 2
    //  Logic: 3^2 == 9;
    //  Output: 9

    //  Input: array = [1, 2, 3] and N = 3
    //  Logic: N is outside of the array, so the result is nil.
    //  Output: nil

//  ⌺ Black Diamond Challenge:
    //  Create another function. This one should accept just an array, and return an array where every element has been raised to the nth power, where n is its index in the array.
    //  Input: [6, 4, 2]
    //  Math: 6^0 = 1, 4^1 = 4, 2^2 = 4
    //  Output: [1, 4, 4]

import Foundation

func nToTheNth(list: [Int], of n: Int) -> Int? {
    guard list.allSatisfy({ $0 >= 0 }), n > 0, n < list.count - 1 else { return nil }
    
    let chosenNumber = list[n]
    
    let result = Int(powl(Double(chosenNumber), Double(n)))
    
    return result
}

func allToTheNth(list: [Int]) -> [Int]? {
    guard list.allSatisfy({ $0 >= 0 }) else { return nil }
    
    var finishedList: [Int] = []
    
    for item in list {
        finishedList.append(Int(powl(Double(item), Double(list.firstIndex(of: item)!))))
    }
    
    return finishedList
}

var unwrappedList: [Int] {
    if let unwrappedList = allToTheNth(list: [2, 2, 2, 2, 2, 2]) {
        return unwrappedList
    }
    return []
}

print(unwrappedList)
