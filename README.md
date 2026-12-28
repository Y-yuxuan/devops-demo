# DevOps 实操考试项目

## 快速开始

```bash
# Java 测试
cd java-junit-demo
mvn test

# C++ 测试（需要 CMake、g++、GTest）
cd ../cpp-gtest-demo
cmake -S . -B build
cmake --build build
ctest --test-dir build --output-on-failure
```

## 已验证结果

```text
Tests run: 6, Failures: 0, Errors: 0, Skipped: 0
BUILD SUCCESS
```

## 推送代码

```bash
git add .
git commit -m "init devops junit and gtest demo"
git branch -M main
git remote add origin <你的GitHub或GitLab仓库地址>
git push -u origin main
```


