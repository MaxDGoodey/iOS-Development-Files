//  🏔️ MTECH Code Challenge ND04: "camelCase & snake_case" 🐫🐍
//  Concept: Practice using a string as a collection, evaluating and modifying it as needed

//  Instructions:
    //  Create two functions toCamelCase() and toSnakeCase() that each take a single string and convert it into either camelCase or snake_case. If you're not sure what these terms mean, google it.

//  Notes:
    //  You can assume that the input will always be appropriately formatted as either camelCase or snake_case, depending on the function being called.

//  Examples:
    //  Input: toCamelCase("hello_edabit"), Output: "helloEdabit"
    //  Input: toSnakeCase("helloEdabit"), Output: "hello_edabit"
    //  Input: toCamelCase("is_modal_open"), Output: "isModalOpen"
    //  Input: toSnakeCase("getColor"), Output: "get_color"

//  ⌺ Black Diamond Challenge:
    //  Write another function that can identify whether a String is in camelCase or snake_case; use that function to sanitize your input to the other two functions.
    //  Write two more functions that convert a string into PascalCase and kebab-case, respectively.

import Foundation

func toCamelCase(_ input: String) {
    guard input.contains("_") else {
        print(input)
        return
    }
    var output = ""
    var capitalizeNext = false
    
    for character in input {
        if character == "_" {
            capitalizeNext = true
            continue
        } else if capitalizeNext {
            output.append(character.uppercased())
            capitalizeNext = false
            continue
        } else {
            output.append(character)
        }
    }
    
    print(output)
}

toCamelCase("hello_there_what")

func toSnakeCase(_ input: String) {
    var output = ""
    
    for character in input {
        if character.isUppercase {
            output.append("_")
        }
        
        output.append(character.lowercased())
    }
    
    print(output)
}

toSnakeCase("helloThereWhat")
