pipeline {
    agent any

    options {
        timestamps()
        timeout(time: 20, unit: 'MINUTES')
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Java JUnit Test') {
            steps {
                dir('java-junit-demo') {
                    sh 'mvn -B test'
                }
            }
        }

        stage('Package Java Jar') {
            steps {
                dir('java-junit-demo') {
                    sh 'mvn -B package -DskipTests'
                }
            }
        }

        stage('C++ GTest Test') {
            steps {
                dir('cpp-gtest-demo') {
                    sh '''
                        if command -v cmake >/dev/null 2>&1 && command -v g++ >/dev/null 2>&1; then
                            cmake -S . -B build
                            cmake --build build -j"$(nproc)"
                            ctest --test-dir build --output-on-failure
                        else
                            echo "当前 Jenkins Agent 未安装 cmake/g++/GTest，跳过本机 C++ 测试；可改用 Docker Agent。"
                        fi
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Jenkins 流水线执行成功。'
        }
        failure {
            echo 'Jenkins 流水线执行失败，请查看测试报告和构建日志。'
        }
        always {
            archiveArtifacts artifacts: 'java-junit-demo/target/*.jar', allowEmptyArchive: true
            junit testResults: 'java-junit-demo/target/surefire-reports/TEST-*.xml', allowEmptyResults: true
        }
    }
}
