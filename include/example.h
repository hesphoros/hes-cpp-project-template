#ifndef EXAMPLE_H
#define EXAMPLE_H

#include <string>

/**
 * @brief Example class demonstrating basic structure
 */
class Example {
public:
    /**
     * @brief Construct a new Example object
     */
    Example();
    
    /**
     * @brief Destroy the Example object
     */
    ~Example();
    
    /**
     * @brief Greet a user by name
     * @param name The name to greet
     */
    void greet(const std::string& name);
    
    /**
     * @brief Add two integers
     * @param a First integer
     * @param b Second integer
     * @return Sum of a and b
     */
    int add(int a, int b);
};

#endif // EXAMPLE_H
