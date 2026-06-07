// simple groovy script
class Greeter {
  String name

  String greet() {
    "Hello, ${name}!"
  }
}

def greeter = new Greeter(name: "World")
println greeter.greet()
