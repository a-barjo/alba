import java.util.List;

public record Person(String name, int age) {}

var people = List.of(new Person("Alice", 30), new Person("Bob", 25));
var names = people.stream()
   .filter(p -> p.age() > 28)
   .map(Person::name)
   .toList();

System.out.println("""
   Selected: %s
   """.formatted(names));
