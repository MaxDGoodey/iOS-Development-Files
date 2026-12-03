//  🏔️ MTECH Code Challenge CS11: "Find a Value in an Array"
//  Concept: Practice looking up data in an array; create functions which accept different types of parameters (aka Function Overloading); (Optional) Learn about Generics from the instructor

//  Instructions:
    //  You will be given an array a and a value x. All you need to do is check whether the provided array contains the value.
    //  The type of a and x can be String OR Int.
    //  Return true if the array contains the value, false if not.
    //  Take note of the wording of this problem. I should be able to pass in either an array of strings or an array of Ints and it will work the same.

//  Notes:
    //  If you're stuck, look up function overloading.

//  Examples:
    //  Input: array: [3, 4, 5, 8, 9], x: 3
    //  Output: true

    //  Input: array: ["hi", "hello", "howdy"], x: "sup"
    //  Output: false

//  ⌺ Black Diamond Challenge:
    //  Create another function. Accomplish the same goal using generics instead of function overloading.

import Foundation

protocol TypesOfT: Equatable {}
extension Int: TypesOfT {}
extension String: TypesOfT {}

func listHasValue(a: [Int], x: Int) -> Bool {
    if a.contains(x) {
        return true
    }
    return false
}

func listHasValue(a: [String], x: String) -> Bool {
    if a.contains(x) {
        return true
    }
    return false
}

func listHasValueUsingGenerics<T: TypesOfT>(a: [T], x: T) -> Bool {
    if a.contains(x) {
        return true
    }
    return false
}

print(listHasValue(a: [3, 4, 5, 8, 9], x: 3))
print(listHasValue(a: ["hi", "hello", "howdy"], x: "sup"))
print(listHasValueUsingGenerics(a: [5, 1, 2], x: 3))
