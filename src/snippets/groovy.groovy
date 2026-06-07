def greet = { String name -> "Hello, $name!" }
def people = [name: "Alice", age: 30]

println greet(people?.name ?: "stranger")
println "Age: ${people?.age ?: 'unknown'}"
