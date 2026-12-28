cmake_minimum_required(VERSION 3.16)
project(gtest_demo CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(GTest REQUIRED)
include(GoogleTest)

add_library(calculator calculator.cpp)

add_executable(calculator_test calculator_test.cpp)
target_link_libraries(calculator_test PRIVATE calculator GTest::gtest_main)

gtest_discover_tests(calculator_test)
