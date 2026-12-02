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
    Write-Error "No se encontró age.exe. Instala age y vuelve a ejecutar este script."
    exit 1
}

$inputPath = [System.IO.Path]::GetFullPath($InputFile)
$outputPath = [System.IO.Path]::GetFullPath($OutputFile)

if (-not (Test-Path -LiteralPath $inputPath -PathType Leaf)) {
    Write-Error "No existe el archivo de entrada: $inputPath"
    exit 1
}

if (Test-Path -LiteralPath $outputPath) {
    Write-Error "El archivo de salida ya existe. Elimínalo o elige otro nombre para evitar sobrescribirlo: $outputPath"
    exit 1
}

if ($Mode -eq "Encrypt") {
    Write-Host "age solicitará una frase de contraseña segura. No la escribas en el comando ni la guardes en el repositorio."
    & $ageCommand.Source -p -o $outputPath $inputPath
}
else {
    Write-Host "Introduce la frase de contraseña usada al cifrar el documento."
    & $ageCommand.Source -d -o $outputPath $inputPath
}

if ($LASTEXITCODE -ne 0) {
    if (Test-Path -LiteralPath $outputPath) {
        Remove-Item -LiteralPath $outputPath -Force
    }
    Write-Error "age terminó con un error. No se generó un archivo de salida válido."
    exit $LASTEXITCODE
}

Write-Host "Operación completada: $outputPath" -ForegroundColor Green
if ($Mode -eq "Encrypt") {
    Write-Warning "Verifica que puedas descifrar el archivo antes de eliminar la copia original."
}
