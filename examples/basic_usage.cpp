#include <iostream>

#include "example.h"

int main() {
    std::cout << "=== Basic Usage Example ===" << std::endl;

    // Create an Example object
    Example example;

    // Greet a user
    example.greet("World");

    // Perform addition
    int result = example.add(10, 20);
    std::cout << "10 + 20 = " << result << std::endl;

    return 0;
}
