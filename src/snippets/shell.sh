#!/usr/bin/env bash
# pipes, subshells, parameter expansion
names=("Alice" "Bob" "Charlie")

result=$(printf "%s\n" "${names[@]}" | grep A | tr '[:lower:]' '[:upper:]')
echo "Filtered: ${result:-none}"

count="${#names[@]}"
echo "Count: ${count}"
