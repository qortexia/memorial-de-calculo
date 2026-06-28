# first-push.ps1 — envia o repo local para GitHub (primeira vez)
# Repo: https://github.com/qortexia/memorial-de-calculo
#
# Pre-requisito: gh auth login (token invalido hoje — rode antes do push)
#   gh auth login -h github.com -p https -w
#
# Seguranca: .env e js/config.local.js estao no .gitignore (nao sobem)

$ErrorActionPreference = "Stop"
Set-Location (Split-Path $PSScriptRoot -Parent)

if (-not (git remote get-url origin 2>$null)) {
  git remote add origin https://github.com/qortexia/memorial-de-calculo.git
}

$auth = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "GitHub CLI nao autenticado. Rode:" -ForegroundColor Yellow
  Write-Host "  gh auth login -h github.com -p https -w" -ForegroundColor Cyan
  exit 1
}

Write-Host "Enviando master -> main (historico completo)..." -ForegroundColor Green
git push -u origin master:main

if ($LASTEXITCODE -eq 0) {
  Write-Host "OK: https://github.com/qortexia/memorial-de-calculo" -ForegroundColor Green
} else {
  exit $LASTEXITCODE
}
