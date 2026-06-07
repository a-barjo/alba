protocol Speakable {
   var name: String { get }
   func greet() -> String
}

struct Person: Speakable {
   let name: String
   func greet() -> String { "Hello, \(name)!" }
}

let maybe: Person? = Person(name: "Alice")
if let p = maybe {
   print(p.greet())
}
