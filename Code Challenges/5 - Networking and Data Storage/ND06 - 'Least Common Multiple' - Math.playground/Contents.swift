//  🏔️ MTECH Code Challenge ND06: "Least Common Multiple"
//  Concept: Practice translating fundamental math skills into Swift code

//  Instructions:
    //  Write a function that returns the least common multiple (LCM) of two integers.

//  Notes:
    //  Both values will be positive.
    //  The LCM is the smallest integer that is divisible by both numbers such that the remainder is zero.

//  Examples:
    //  Input: lcm(9, 18), Output: 18
    //  Input: lcm(8, 5), Output: 40
    //  Input: lcm(17, 11), Output: 187

//  ⌺ Black Diamond Challenge:
    //  Write another function that will identify the greatest common factor (aka the greatest common divisor)

import Foundation

func lcm(_ input1: Int, _ input2: Int) -> Int {
    var smallest = min(input1, input2)
    var count = smallest
    
    guard input1 > 0 && input2 > 0 else {
        return 0
    }
    
    
    while true {
        if count % input1 == 0 && count % input2 == 0 {
            return count
        }
        
        count += smallest
        
        if count > input1 * input2 {
            print("an error occured")
            return 0
        }
    }
}

print(lcm(8, 5))
