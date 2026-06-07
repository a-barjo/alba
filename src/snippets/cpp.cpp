#include <iostream>
#include <memory>
#include <vector>

template <typename T>
class ScopedVector {
   std::vector<T> data_;
public:
   ScopedVector(std::initializer_list<T> il) : data_(il) {}
   ScopedVector(ScopedVector &&other) noexcept
       : data_(std::move(other.data_)) {}
   void push(T val) { data_.push_back(val); }
   auto begin() const { return data_.begin(); }
   auto end() const { return data_.end(); }
};

int main() {
   auto sv = ScopedVector({1, 2, 3});
   sv.push(4);
   for (auto n : sv) std::cout << n << " ";
}
