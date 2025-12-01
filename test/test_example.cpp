#include <gtest/gtest.h>
#include "example.h"

class ExampleTest : public ::testing::Test {
protected:
    void SetUp() override {
        // Setup code before each test
    }

    void TearDown() override {
        // Cleanup code after each test
    }

    Example example;
};

TEST_F(ExampleTest, AddPositiveNumbers) {
    EXPECT_EQ(example.add(2, 3), 5);
}

TEST_F(ExampleTest, AddNegativeNumbers) {
    EXPECT_EQ(example.add(-2, -3), -5);
}

TEST_F(ExampleTest, AddMixedNumbers) {
    EXPECT_EQ(example.add(-2, 5), 3);
}

TEST_F(ExampleTest, AddZero) {
    EXPECT_EQ(example.add(0, 5), 5);
    EXPECT_EQ(example.add(5, 0), 5);
}
