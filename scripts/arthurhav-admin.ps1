$ErrorActionPreference = "Stop"

$Root = Split-Path $PSScriptRoot -Parent
$Private = Join-Path $Root "private-docs"

$Documents = @(
    @{ Name = "Índice maestro"; Path = "01-MASTER\ARTHURHAV-MASTER-INDEX.md" },
    @{ Name = "Manual operativo"; Path = "01-MASTER\OPERATIONS-MANUAL.md" },
    @{ Name = "Registro de proyectos"; Path = "02-PROJECTS\PROJECT-REGISTER.md" },
    @{ Name = "Registro de clientes"; Path = "03-CLIENTS\CLIENT-REGISTER.md" },
    @{ Name = "Registro de licencias"; Path = "04-LICENSES\LICENSE-REGISTER.md" },
    @{ Name = "Política de licencias"; Path = "04-LICENSES\ARTHURHAV-LICENSE-POLICY-DRAFT.md" },
    @{ Name = "Catálogo de servicios"; Path = "05-BUSINESS\SERVICE-CATALOG.md" },
    @{ Name = "Plantilla de pedidos"; Path = "05-BUSINESS\ORDER-TEMPLATE.md" },
    @{ Name = "Registro financiero"; Path = "05-BUSINESS\FINANCE-REGISTER.md" }
)

function Show-Header {
    Clear-Host
    Write-Host "============================================" -ForegroundColor Magenta
    Write-Host "          ARTHURHAV CONTROL CENTER           " -ForegroundColor Magenta
    Write-Host "============================================" -ForegroundColor Magenta
    Write-Host " Panel local de administración" -ForegroundColor Gray
    Write-Host ""
}

function Show-Documents {
    Write-Host "`nESTADO DE DOCUMENTOS PRIVADOS" -ForegroundColor Cyan
    Write-Host "--------------------------------------------"

    foreach ($doc in $Documents) {
        $path = Join-Path $Private $doc.Path
        $encrypted = "$path.age"

        if (Test-Path $path) {
            Write-Host "[LOCAL]     $($doc.Name)" -ForegroundColor Green
        }
        elseif (Test-Path $encrypted) {
            Write-Host "[CIFRADO]   $($doc.Name) - original no disponible" -ForegroundColor Yellow
        }
        else {
            Write-Host "[NO EXISTE] $($doc.Name)" -ForegroundColor DarkGray
        }
    }

    Write-Host ""
}

function Open-Document {
    Show-Documents

    $available = @()
    for ($i = 0; $i -lt $Documents.Count; $i++) {
        $path = Join-Path $Private $Documents[$i].Path
        if (Test-Path $path) {
            $available += $i
        }
    }

    if ($available.Count -eq 0) {
        Write-Host "No hay documentos locales disponibles para abrir." -ForegroundColor Yellow
        return
    }

    $choice = Read-Host "Escribe el numero del documento que deseas abrir (0 para cancelar)"

    if ($choice -notmatch '^\d+$' -or [int]$choice -eq 0) {
        return
    }

    $index = [int]$choice - 1

    if ($index -lt 0 -or $index -ge $Documents.Count) {
        Write-Host "Opcion no valida." -ForegroundColor Red
        return
    }

    $path = Join-Path $Private $Documents[$index].Path

    if (!(Test-Path $path)) {
        Write-Host "El documento original no esta disponible localmente." -ForegroundColor Yellow
        return
    }

    Start-Process -FilePath "notepad.exe" -ArgumentList ('"{0}"' -f $path)
}

function Show-GitStatus {
    Write-Host "`nESTADO DEL REPOSITORIO" -ForegroundColor Cyan
    Write-Host "--------------------------------------------"

    Push-Location $Root
    try {
        git status -sb
        if ($LASTEXITCODE -ne 0) {
            Write-Host "No se pudo consultar Git." -ForegroundColor Red
        }
    }
    finally {
        Pop-Location
    }
}

function Run-Audit {
    $audit = Join-Path $PSScriptRoot "audit-private-docs.ps1"

    if (Test-Path $audit) {
        & $audit
    }
    else {
        Write-Host "No se encontro el auditor de seguridad." -ForegroundColor Red
    }
}

do {
    Show-Header

    Write-Host " [1] Consultar documentos y registros"
    Write-Host " [2] Abrir un documento local"
    Write-Host " [3] Consultar estado de GitHub / Git"
    Write-Host " [4] Ejecutar auditoria de seguridad"
    Write-Host " [5] Consultar estructura privada"
    Write-Host " [0] Salir"
    Write-Host ""

    $option = Read-Host "Selecciona una opcion"

    switch ($option) {
        "1" {
            Show-Documents
            Read-Host "Presiona Enter para continuar" | Out-Null
        }
        "2" {
            Open-Document
            Read-Host "Presiona Enter para continuar" | Out-Null
        }
        "3" {
            Show-GitStatus
            Read-Host "Presiona Enter para continuar" | Out-Null
        }
        "4" {
            Run-Audit
            Read-Host "Presiona Enter para continuar" | Out-Null
        }
        "5" {
            Write-Host "`nESTRUCTURA PRIVATE-DOCS" -ForegroundColor Cyan
            Get-ChildItem $Private -Directory |
                Select-Object -ExpandProperty Name
            Write-Host ""
            Read-Host "Presiona Enter para continuar" | Out-Null
        }
        "0" {
            Write-Host "`nCerrando ArthurHAV Control Center..." -ForegroundColor Magenta
        }
        default {
            Write-Host "`nOpcion no valida." -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
} while ($option -ne "0")
