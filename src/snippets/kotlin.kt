data class Person(val name: String, val age: Int)

fun main() {
   val people = listOf(Person("Alice", 30), null)
   people.forEach { person ->
      person?.let {
         println("${it.name} is ${it.age}")
      } ?: println("unknown person")
   }
}
