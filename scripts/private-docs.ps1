param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("Encrypt", "Decrypt")]
    [string]$Mode,

    [Parameter(Mandatory = $true)]
    [string]$InputFile,

    [Parameter(Mandatory = $true)]
    [string]$OutputFile
)

$ErrorActionPreference = "Stop"

$ageCommand = Get-Command "age" -ErrorAction SilentlyContinue
if (-not $ageCommand) {
    throw "No se encontro age.exe. Instala age y vuelve a ejecutar este script."
}

# Resolve relative paths from the PowerShell working directory explicitly.
$workingDirectory = (Get-Location).ProviderPath

if ([System.IO.Path]::IsPathRooted($InputFile)) {
    $inputCandidate = $InputFile
}
else {
    $inputCandidate = Join-Path -Path $workingDirectory -ChildPath $InputFile
}

try {
    $inputPath = (Resolve-Path -LiteralPath $inputCandidate -ErrorAction Stop).Path
}
catch {
    throw "No existe el archivo de entrada: $inputCandidate"
}

if ([System.IO.Path]::IsPathRooted($OutputFile)) {
    $outputCandidate = $OutputFile
}
else {
    $outputCandidate = Join-Path -Path $workingDirectory -ChildPath $OutputFile
}

$outputPath = [System.IO.Path]::GetFullPath($outputCandidate)
$outputDirectory = Split-Path -Parent $outputPath

if (-not (Test-Path -LiteralPath $outputDirectory -PathType Container)) {
    throw "No existe la carpeta de salida: $outputDirectory"
}

if (Test-Path -LiteralPath $outputPath) {
    throw "El archivo de salida ya existe. Elige otro nombre o elimina primero el archivo si ya verificaste que puedes recuperarlo: $outputPath"
}

if ($Mode -eq "Encrypt") {
    Write-Host "age solicitara una frase de contrasena segura. No la escribas en el comando ni la guardes en el repositorio."
    & $ageCommand.Source -p -o $outputPath $inputPath
}
else {
    Write-Host "Introduce la frase de contrasena usada al cifrar el documento."
    & $ageCommand.Source -d -o $outputPath $inputPath
}

$ageExitCode = $LASTEXITCODE
if ($ageExitCode -ne 0) {
    if (Test-Path -LiteralPath $outputPath) {
        Remove-Item -LiteralPath $outputPath -Force
    }
    throw "age termino con un error (codigo $ageExitCode). No se conservo un archivo de salida parcial."
}

Write-Host "Operacion completada: $outputPath" -ForegroundColor Green
if ($Mode -eq "Encrypt") {
    Write-Warning "Verifica que puedas descifrar el archivo antes de eliminar la copia original."
}
