<#
  Spring(Java) 개발환경 설치 스크립트 - Windows 11
  관리자 권한 PowerShell 에서:
    powershell -ExecutionPolicy Bypass -File .\install.ps1

  옵션:
    -SkipRuntimes   winget 런타임(JDK/Git/Gradle/Maven/Docker) 설치 생략
    -SkipIDE        IntelliJ IDEA Community 설치 생략
#>
param(
  [switch]$SkipRuntimes,
  [switch]$SkipIDE
)

$ErrorActionPreference = "Stop"

# ── 고정 버전/winget 패키지 ───────────────────────────────
$Runtimes = @(
  @{ Name = "Temurin JDK 21 (LTS)"; Id = "EclipseAdoptium.Temurin.21.JDK" },
  @{ Name = "Git";                  Id = "Git.Git" },
  @{ Name = "Gradle";               Id = "Gradle.Gradle" },
  @{ Name = "Apache Maven";         Id = "Apache.Maven" },
  @{ Name = "Docker Desktop";       Id = "Docker.DockerDesktop" }
)
$IDE = @{ Name = "IntelliJ IDEA Community"; Id = "JetBrains.IntelliJIDEA.Community" }

function Install-Winget($pkg) {
  Write-Host "▶ 설치: $($pkg.Name) [$($pkg.Id)]" -ForegroundColor Cyan
  winget install --id $pkg.Id -e --silent --accept-package-agreements --accept-source-agreements
}

# ── 런타임 ────────────────────────────────────────────────
if (-not $SkipRuntimes) {
  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "winget 이 없습니다. '앱 설치 관리자(App Installer)' 를 Microsoft Store 에서 설치하세요."
  }
  foreach ($r in $Runtimes) { Install-Winget $r }
} else { Write-Host "런타임 설치 건너뜀 (-SkipRuntimes)" -ForegroundColor Yellow }

# ── IDE ───────────────────────────────────────────────────
if (-not $SkipIDE) { Install-Winget $IDE }
else { Write-Host "IDE 설치 건너뜀 (-SkipIDE)" -ForegroundColor Yellow }

# ── JAVA_HOME 설정 (Temurin 21) ───────────────────────────
$jdk = Get-ChildItem "C:\Program Files\Eclipse Adoptium" -Directory -ErrorAction SilentlyContinue |
       Where-Object { $_.Name -like "jdk-21*" } | Select-Object -First 1
if ($jdk) {
  [Environment]::SetEnvironmentVariable("JAVA_HOME", $jdk.FullName, "User")
  Write-Host "JAVA_HOME = $($jdk.FullName) (사용자 환경변수)" -ForegroundColor Green
} else {
  Write-Host "Temurin 21 경로를 못 찾았습니다. JAVA_HOME 수동 설정 필요." -ForegroundColor Yellow
}

# ── 버전 검증 ─────────────────────────────────────────────
Write-Host "`n===== 설치 검증 (새 터미널에서 PATH 반영됨) =====" -ForegroundColor Magenta
foreach ($c in "java -version", "javac -version", "gradle -version", "mvn -version", "git --version", "docker --version") {
  Write-Host "`n# $c" -ForegroundColor DarkGray
  try { Invoke-Expression $c } catch { Write-Host "(미반영 - 터미널 재시작 후 확인)" -ForegroundColor Yellow }
}
Write-Host "`n완료. 터미널을 새로 열어 PATH/JAVA_HOME 을 적용하세요." -ForegroundColor Green
