#!/usr/bin/env bash
#
# Spring(Java) 개발환경 설치 스크립트 - macOS / Linux
# 사용법:
#   chmod +x install.sh
#   ./install.sh
#
# Java/Gradle/Maven/Spring Boot CLI 는 SDKMAN 으로,
# Git/Docker 는 brew(macOS) 또는 apt(Linux) 로 설치한다.

set -euo pipefail

# ── 고정 버전 ─────────────────────────────────────────────
JAVA_VERSION="21.0.7-tem"   # Temurin 21 LTS (sdk list java 로 정확한 식별자 확인)
# Gradle/Maven/Spring Boot CLI 는 SDKMAN 최신 사용

echo "===== SDKMAN 설치 확인 ====="
if [ ! -d "$HOME/.sdkman" ]; then
  curl -s "https://get.sdkman.io" | bash
fi
set +u; source "$HOME/.sdkman/bin/sdkman-init.sh"; set -u

echo "===== Java / Gradle / Maven / Spring Boot CLI ====="
sdk install java "$JAVA_VERSION" || sdk install java   # 식별자 없으면 기본 최신 LTS
sdk install gradle
sdk install maven
sdk install springboot

echo "===== Git / Docker ====="
if [[ "$OSTYPE" == "darwin"* ]]; then
  if ! command -v brew >/dev/null 2>&1; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  brew install git
  brew install --cask docker
else
  sudo apt-get update
  sudo apt-get install -y git docker.io
fi

echo "===== 설치 검증 ====="
java -version
gradle -version
mvn -version
spring --version
git --version
docker --version
echo "완료. 새 셸을 열거나 'source ~/.sdkman/bin/sdkman-init.sh' 후 사용하세요."
