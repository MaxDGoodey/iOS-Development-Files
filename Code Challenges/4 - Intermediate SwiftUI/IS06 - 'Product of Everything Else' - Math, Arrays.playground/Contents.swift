//  🏔️ MTECH Code Challenge IS06: "Product of Everything Else"
//  Concept: Practice solving unique math problems

//  Instructions:
    //  Create a function which accepts and returns an array of integers.
    //  For the output array, replace each number in the input array with the product of all the numbers in the array except the number at that index itself.
    //  So in [1, 2, 3, 4, 5], 1 would be replaced with 2 * 3 * 4 * 5 = 120.

//  Examples:
    //  Input: [1, 2, 3, 4, 5]
    //  Output: [120, 60, 40, 30, 24]

//  ⌺ Black Diamond Challenge:
    //  Extend the function to handle an additional optional parameter, 'excludeZeroes', which is a Boolean.
    //  If 'excludeZeroes' is true, the function should exclude any zeroes in the input array when calculating the products. Otherwise, the function should behave as originally specified.

import Foundation

func productOfElse(_ list: [Int]) -> [Int] {
    var finalList: [Int] = []
    for index in (0..<list.count) {
        var indexedList: [Int] = list
        indexedList.remove(at: index)
        finalList.append(indexedList.reduce(1, *))
    }
    return finalList
}

productOfElse([1, 2, 3, 4, 5])

