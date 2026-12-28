package com.example;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class CalculatorTest {

    private final Calculator calculator = new Calculator();

    @Test
    @DisplayName("两个正数相加")
    void addShouldReturnSum() {
        assertEquals(5, calculator.add(2, 3));
    }

    @Test
    @DisplayName("两个负数相加")
    void addNegativeNumbers() {
        assertEquals(-5, calculator.add(-2, -3));
    }

    @Test
    @DisplayName("减法结果正确")
    void subtractShouldReturnDifference() {
        assertEquals(1, calculator.subtract(5, 4));
    }

    @Test
    @DisplayName("乘法结果正确")
    void multiplyShouldReturnProduct() {
        assertEquals(12, calculator.multiply(3, 4));
    }

    @Test
    @DisplayName("除法结果正确")
    void divideShouldReturnQuotient() {
        assertEquals(2.5, calculator.divide(5, 2), 0.0001);
    }

    @Test
    @DisplayName("除数为 0 时抛出异常")
    void divideByZeroShouldThrowException() {
        IllegalArgumentException exception = assertThrows(
                IllegalArgumentException.class,
                () -> calculator.divide(10, 0)
        );
        assertEquals("除数不能为 0", exception.getMessage());
    }
}
