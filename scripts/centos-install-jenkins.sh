#!/bin/bash
set -euo pipefail

# CentOS Stream / CentOS 8+ 安装 Jenkins。Jenkins 需要 JDK 17。
sudo dnf install -y java-17-openjdk java-17-openjdk-devel

sudo wget -O /etc/yum.repos.d/jenkins.repo \
  https://pkg.jenkins.io/redhat-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

sudo dnf install -y jenkins
sudo systemctl enable --now jenkins

sleep 10
echo "浏览器访问: http://服务器IP:8080"
echo "初始管理员密码:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
