#include "calculator.h"
#include <gtest/gtest.h>

TEST(CalculatorTest, AddReturnsSum) {
    Calculator calculator;
    EXPECT_EQ(5, calculator.add(2, 3));
}

TEST(CalculatorTest, SubtractReturnsDifference) {
    Calculator calculator;
    EXPECT_EQ(1, calculator.subtract(5, 4));
}

TEST(CalculatorTest, MultiplyReturnsProduct) {
    Calculator calculator;
    EXPECT_EQ(12, calculator.multiply(3, 4));
}

TEST(CalculatorTest, DivideReturnsQuotient) {
    Calculator calculator;
    EXPECT_NEAR(2.5, calculator.divide(5.0, 2.0), 0.0001);
}

TEST(CalculatorTest, DivideByZeroThrows) {
    Calculator calculator;
    EXPECT_THROW(calculator.divide(10.0, 0.0), std::invalid_argument);
}

int main(int argc, char** argv) {
    testing::InitGoogleTest(&argc, argv);
    return RUN_ALL_TESTS();
}
