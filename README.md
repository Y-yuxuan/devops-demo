# DevOps 实操考试项目

这是《DevOps 原理与实践》期末实操演示项目，包含 Java JUnit、C++ GTest、GitHub Actions、GitLab CI、Jenkinsfile、Docker 与 CentOS 安装脚本。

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

完整八道题操作步骤、截图位置和注意事项见：

- [考试操作答案与提交说明.md](./考试操作答案与提交说明.md)
