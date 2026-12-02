$ErrorActionPreference = "Stop"

Write-Host "`n======================================" -ForegroundColor Magenta
Write-Host " ARTHURHAV - PRIVATE DOCS SECURITY AUDIT" -ForegroundColor Magenta
Write-Host "======================================`n" -ForegroundColor Magenta

$root = "private-docs"
$issues = 0

if (!(Test-Path $root)) {
    Write-Host "ERROR: No existe private-docs." -ForegroundColor Red
    exit 1
}

# 1. Revisar documentos Markdown locales
Write-Host "[1/4] Revisando documentos privados locales..." -ForegroundColor Cyan

$markdownFiles = Get-ChildItem $root -Recurse -File -Filter "*.md" |
    Where-Object { $_.Name -ne "README.md" }

foreach ($file in $markdownFiles) {
    $relative = $file.FullName.Substring((Get-Location).Path.Length + 1)
    git check-ignore -q -- $relative

    if ($LASTEXITCODE -ne 0) {
        Write-Host "RIESGO: archivo Markdown no protegido: $relative" -ForegroundColor Red
        $issues++
    }
}

# 2. Revisar archivos rastreados por Git
Write-Host "`n[2/4] Revisando archivos rastreados..." -ForegroundColor Cyan

$tracked = @(git ls-files -- $root)

foreach ($file in $tracked) {
    if ($file -ne "private-docs/README.md" -and
        $file -notlike "*.age") {
        Write-Host "RIESGO: archivo privado rastreado: $file" -ForegroundColor Red
        $issues++
    }
}

# 3. Revisar archivos preparados para commit
Write-Host "`n[3/4] Revisando archivos preparados..." -ForegroundColor Cyan

$staged = @(git diff --cached --name-only)

foreach ($file in $staged) {
    if ($file -like "private-docs/*" -and
        $file -ne "private-docs/README.md" -and
        $file -notlike "*.age") {
        Write-Host "RIESGO: archivo privado preparado: $file" -ForegroundColor Red
        $issues++
    }
}

# 4. Contar archivos cifrados
Write-Host "`n[4/4] Contando documentos cifrados..." -ForegroundColor Cyan

$encrypted = @(Get-ChildItem $root -Recurse -File -Filter "*.age")
Write-Host "Documentos cifrados encontrados: $($encrypted.Count)" -ForegroundColor Gray

Write-Host "`n======================================" -ForegroundColor Magenta

if ($issues -eq 0) {
    Write-Host "AUDITORIA SUPERADA" -ForegroundColor Green
    Write-Host "No se detectaron riesgos en las comprobaciones." -ForegroundColor Green
    exit 0
}
else {
    Write-Host "AUDITORIA CON ADVERTENCIAS: $issues" -ForegroundColor Red
    Write-Host "Revisa los archivos señalados antes de hacer push." -ForegroundColor Yellow
    exit 1
}
