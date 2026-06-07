var people = new List<Person> {
   new("Alice", 30), new("Bob", 25), new("Eve", 35)
};

var result = people.Where(p => p.Age > 28)
                   .Select(p => p.Name);

await foreach (var name in result.ToAsyncEnumerable())
   Console.WriteLine(name);

public record Person(string Name, int Age);
