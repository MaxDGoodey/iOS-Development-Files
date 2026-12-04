/*:
 ## Exercise - Optional Fields
 
 Some products have no price. The JSON leaves the key out or sends `null`.
 */


import Foundation

let productsJSON = """
[
    { "name": "Russet Potatoes", "pricePerPound": 1.25 },
    { "name": "Butternut Squash", "pricePerPound": 2.10 },
    { "name": "Mystery Heirloom Tomatoes" },
    { "name": "Pumpkins", "pricePerPound": null }
]
"""
let productsData = Data(productsJSON.utf8)


//:  Make a struct named `Product` with `name: String` and `pricePerPound: Double`. Do not make the price optional yet. Decode `productsData` into `[Product]` and run the playground. The console should show an error that starts with `keyNotFound`, and its coding path should include `Index 2` and `pricePerPound`.
struct Product: Codable {
    let name: String
    let pricePerPound: Double?
}

var products = try JSONDecoder().decode([Product].self, from: productsData)



/*:
 Change `pricePerPound` to a `Double?` and run it again. It should decode all four products.
 
 Loop over the products. Use `if let` to print the price when there is one, and "ask the vendor" when it is `nil`. Do not use `0` or `??` with a number. A price of `$0.00` would tell customers the pumpkins are free. Your output should match this:
 
 Russet Potatoes: $1.25 per pound
 Butternut Squash: $2.10 per pound
 Mystery Heirloom Tomatoes: ask the vendor
 Pumpkins: ask the vendor
 */
func returnCorrectPrice(product: Product) -> String {
    if let price = product.pricePerPound {
        "$\(price.formatted(.currency(code: "USD"))) per pound"
    } else {
        "ask the vendor"
    }
}

for product in products {
    print("\(product.name): \(returnCorrectPrice(product: product))")
}




/*:
 [Previous](@previous)  |  page 4 of 9  |  [Next: Exercise - Dates](@next)
 */
