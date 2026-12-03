//  🏔️ MTECH Code Challenge ND03: "Print Plurals"
//  Concept: Practice looping over an array of data and analyzing its contents

//  Instructions:
    //  Write a function that takes in an array of strings. Print all the plural strings that end in 's'

//  Notes:
    //  You do not need to worry about irregular plurals ("deer", "geese")
    //  You do not need to worry about other words that end in 's' ("class", "GPS")

//  Examples:
    //  Input: ["Apple", "Oranges", "Pineapple", "Bananas", "Grapes", "Raspberry"]
    //  Output:
        //  Oranges
        //  Bananas
        //  Grapes

//  ⌺ Black Diamond Challenge:
    //  Write an answer to the following question as a comment: What do you think it would involve to write a function that does identify irregular plurals and exclude words that happen to end in 's'? What would you have to do to accomplish that?
    //  Write another function that converts all singular strings in an array to plural, but does not add an 's' if they are already plural. (You still do not need to worry about irregular plurals.)
    //  Input: ["Apple", "Oranges", "Pineapple", "Bananas", "Grapes"]
    //  Output: Apples, Oranges, Pineapples, Bananas, Grapes

import Foundation

func endsWithS(_ input: String) -> Bool {
    if input.lowercased().hasSuffix("s") {
        return true
    }
    return false
}

func printPlurals(_ input: [String]) {
    print(input.filter {endsWithS($0)})
}
 
printPlurals(["Apple", "Oranges", "Pineapple", "Bananas", "Grapes", "Raspberry"])

// I'd use the free dictionary API that has a plural for any word. Request the word you want and use the plural it gives back.

func printAllPlurals(_ input: [String]) {
    print(input.map {
        if endsWithS($0) {
            return $0
        }
        return $0 + "s"
    })
}

printAllPlurals(["Apple", "Oranges", "Pineapple", "Bananas", "Grapes"])
