package main

import "fmt"

type Greeter interface {
   Greet() string
}

type Person struct{ Name string }

func (p Person) Greet() string {
   return "Hi, I'm " + p.Name
}

func main() {
   ch := make(chan string, 2)
   go func() { ch <- Person{"Alice"}.Greet() }()
   go func() { ch <- Person{"Bob"}.Greet() }()
   fmt.Println(<-ch)
   fmt.Println(<-ch)
}
