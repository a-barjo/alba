abstract type Animal end
struct Dog <: Animal; name::String end
struct Cat <: Animal; name::String end

speak(a::Dog) = "$(a.name) says woof"
speak(a::Cat) = "$(a.name) says meow"

pets = [Dog("Rex"), Cat("Luna")]
sounds = speak.(pets)
println(join([s for s in sounds], "\n"))
