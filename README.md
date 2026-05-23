# Spring (Java) 개발환경 Setup

여러 PC에서 **동일한 Java/Spring 개발 환경**을 재현하기 위한 설치 스크립트 모음.
"내 PC에 직접 설치 + 한 줄 셋업" 방식이며, Spring 프로젝트는 보통 `gradlew`/`mvnw`
래퍼로 빌드하므로 전역 Gradle/Maven은 보조용이다.

## 🔒 고정 버전

| 도구 | 버전 |
|------|------|
| Java (Temurin JDK) | 21 (LTS) |
| Gradle | 최신 (winget / SDKMAN) |
| Apache Maven | 최신 |
| Spring Boot CLI | 최신 (mac/Linux SDKMAN) |
| Git | 최신 |
| Docker Desktop | 최신 |
| IDE | IntelliJ IDEA Community |

버전을 바꾸려면 `install.ps1` 상단의 `$Runtimes` 또는 `install.sh` 상단의 `JAVA_VERSION` 을 수정.

## 🪟 설치 — Windows 11

**관리자 권한 PowerShell** 에서:

```powershell
git clone https://github.com/jominhyeong97/Spring_Setup.git
cd Spring_Setup
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

단계 건너뛰기 옵션:

```powershell
.\install.ps1 -SkipRuntimes   # winget 런타임 설치 생략
.\install.ps1 -SkipIDE        # IntelliJ 설치 생략
```

## 🍎 설치 — macOS / Linux

```bash
git clone https://github.com/jominhyeong97/Spring_Setup.git
cd Spring_Setup
chmod +x install.sh
./install.sh
```

## ✅ 설치 후

```bash
java -version          # 21 확인
spring --version       # Spring Boot CLI (mac/Linux)
# 새 Spring 프로젝트는 https://start.spring.io 또는 IntelliJ New Project 로 생성
```

## 🗂️ 파일 구성

```
Spring_Setup/
├── install.ps1        # Windows 설치 스크립트 (winget)
├── install.sh         # macOS/Linux 설치 스크립트 (SDKMAN + brew/apt)
├── README.md
├── .gitignore
└── .gitattributes     # 줄바꿈 고정 (.sh=LF, .ps1=CRLF)
```

## 📝 메모

- 동작 원리(Windows): winget(OS 내장)으로 JDK·Git·Gradle·Maven·Docker 설치 → IntelliJ 설치 → `JAVA_HOME` 을 Temurin 21 로 설정 → 버전 검증 출력.
- 동작 원리(mac/Linux): SDKMAN 으로 Java/Gradle/Maven/Spring Boot CLI 설치 → brew/apt 로 Git/Docker → 버전 검증.
- 실제 설치 검증은 깨끗한 새 PC 또는 VM에서 한 번 돌려보는 것을 권장.
- 컨테이너로 Spring Boot 앱을 배포하려면 프로젝트 루트에 별도 `Dockerfile` 추가(멀티스테이지: `gradle:jdk21` 빌드 → `eclipse-temurin:21-jre` 실행).
