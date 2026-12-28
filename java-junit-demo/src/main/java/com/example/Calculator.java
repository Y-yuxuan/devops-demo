package com.example;

/**
 * 简单计算器，用于演示 JUnit 单元测试。
 */
public class Calculator {

    public int add(int a, int b) {
        return a + b;
    }

    public int subtract(int a, int b) {
        return a - b;
    }

    public int multiply(int a, int b) {
        return a * b;
    }

    public double divide(double a, double b) {
        if (b == 0.0) {
            throw new IllegalArgumentException("除数不能为 0");
        }
        return a / b;
    }
}
