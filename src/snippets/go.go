package main

import (
	"fmt"
	"strings"
)

// User represents a person
type User struct {
	Name string
	Age  int
}

// NewUser creates a new User
func NewUser(name string, age int) User {
	return User{Name: name, Age: age}
}

// main demonstrates builtins
func main() {
	u := NewUser("alice", 30)
	fmt.Printf("%+v\n", u)

	if u.Age > 18 {
		items := make([]string, 0)
		items = append(items, "adult")
		fmt.Println(items)
	}
}
