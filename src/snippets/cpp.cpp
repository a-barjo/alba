#include <iostream>
#include <vector>
#include <string>

template <typename T>
class Stack {
	std::vector<T> data;

public:
	void push(T value) {
		data.push_back(value);
	}

	T pop() {
		T top = data.back();
		data.pop_back();
		return top;
	}
};

int main() {
	Stack<int> s;
	s.push(42);
	s.push(7);
	std::cout << s.pop() << std::endl;

	auto str = R"(raw string)";
}
