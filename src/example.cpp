#include "example.h"
#include <iostream>

Example::Example() {
    // Constructor implementation
}

Example::~Example() {
    // Destructor implementation
}

void Example::greet(const std::string& name) {
    std::cout << "Hello, " << name << "!" << std::endl;
}

int Example::add(int a, int b) {
    return a + b;
}
