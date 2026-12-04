import Foundation

let orderJSON = """
{
    "orderNumber": 5521,
    "pickupBooth": 12,
    "customer": { "name": "Priya Shah", "phone": "801-555-0142" },
    "items": [
        { "product": "Honeycrisp Apples", "quantity": 6, "price": 0.95 },
        { "product": "Raw Honey (16 oz)", "quantity": 1, "price": 11.50 },
        { "product": "Salad Mix", "quantity": 2, "price": 4.25 }
    ]
}
"""
let orderData = Data(orderJSON.utf8)


/*:
## Exercise - Nested JSON

 Write one `Codable` struct for each object in the JSON: `Customer`, `OrderItem` and `Order`. `Order` must have a `customer` property of type `Customer` and an `items` property of type `[OrderItem]`.
 */
struct Customer: Codable {
    let name: String
    let phone: String
}

struct OrderItem: Codable {
    let product: String
    let quantity: Int
    let price: Double
}

struct Order: Codable {
    let orderNumber: Int
    let pickupBooth: Int
    let customer: Customer
    let items: [OrderItem]
}




/*:
 Decode `orderData` into an `Order`. Print the order using values from all three levels. Add up `quantity * price` for each item to get the total. (Hint: `total.formatted(.currency(code: "USD"))` turns a `Double` into text like `$25.70`.) Your output should match this:

     Order 5521 for Priya Shah, pick up at booth 12
     6 x Honeycrisp Apples
     1 x Raw Honey (16 oz)
     2 x Salad Mix
     Total: $25.70
 */
var order = try JSONDecoder().decode(Order.self, from: orderData)
var total = 0.0

print("\(order.orderNumber) for \(order.customer.name), pick up at booth \(order.pickupBooth)")
for item in order.items {
    print("\(item.quantity) x \(item.product)")
    total += (Double(item.quantity) * item.price)
}

print(total.formatted(.currency(code: "USD")))



/*:
 [Previous](@previous)  |  page 3 of 9  |  [Next: Exercise - Optional Fields](@next)
 */
