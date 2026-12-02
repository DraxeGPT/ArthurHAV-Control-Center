# Inicializa la estructura local de ArthurHAV Private Center.
# Los documentos creados son plantillas en texto claro y NO deben subirse a Git.
$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$privateRoot = Join-Path $repoRoot "private-docs"

$folders = @(
    "01-MASTER",
    "02-PROJECTS",
    "03-CLIENTS",
    "04-LICENSES",
    "05-BUSINESS",
    "06-ARCHIVE"
)

New-Item -ItemType Directory -Path $privateRoot -Force | Out-Null

foreach ($folder in $folders) {
    New-Item -ItemType Directory -Path (Join-Path $privateRoot $folder) -Force | Out-Null
}

function New-PrivateTemplate {
    param(
        [Parameter(Mandatory = $true)]
        [string]$RelativePath,

        [Parameter(Mandatory = $true)]
        [string]$Content
    )

    $targetPath = Join-Path $privateRoot $RelativePath

    if (Test-Path -LiteralPath $targetPath) {
        Write-Host "Se conserva el archivo existente: $RelativePath" -ForegroundColor Yellow
        return
    }

    Set-Content -LiteralPath $targetPath -Value $Content -Encoding UTF8
    Write-Host "Plantilla creada: $RelativePath" -ForegroundColor Green
}

New-PrivateTemplate -RelativePath "01-MASTER/MASTER-INDEX.md" -Content @'
# ArthurHAV | Índice maestro privado

> Documento privado. Mantener en texto claro solo en el equipo local y cifrar con age antes de respaldarlo.

## Identidad y marca
- Marca: ArthurHAV
- Sitio: https://arthurhav.netlify.app/
- GitHub: https://github.com/DraxeGPT
- Paleta: #09060F, #9D00FF, #7000DD, #C084FC
- Estilo: gaming premium, Minecraft/voxel y cyber-neón

## Activos y canales
- Twitch: ArthurHav
- YouTube: ArthurHAV
- TikTok: Draxe GPT

## Índice de proyectos
Añadir aquí referencias a los documentos de 02-PROJECTS.

## Reglas de seguridad
- No almacenar contraseñas, tokens, claves privadas ni códigos de recuperación.
- Guardar solo la información personal o de clientes estrictamente necesaria.
- Mantener una copia de seguridad segura de la frase de age.
- Cifrar cada documento antes de subirlo a un repositorio remoto.
'@

New-PrivateTemplate -RelativePath "02-PROJECTS/PROJECT-TEMPLATE.md" -Content @'
# Ficha de proyecto

## Identificación
- Nombre:
- Código interno:
- Estado: Idea / Planificación / Activo / En pausa / Finalizado
- Fecha de inicio:
- Última actualización:

## Objetivo
Describir el resultado que debe conseguir el proyecto.

## Alcance
- Incluye:
- No incluye:

## Tecnología y recursos
- Plataforma:
- Lenguajes / herramientas:
- Repositorio:
- Sitio / servidor:

## Entregables
- [ ] Entregable 1
- [ ] Entregable 2

## Próximas acciones
- [ ] Acción:
- [ ] Acción:

## Riesgos y decisiones
- Riesgos:
- Decisiones tomadas:

## Historial
| Fecha | Cambio | Motivo |
|---|---|---|
'@

New-PrivateTemplate -RelativePath "03-CLIENTS/CLIENT-TEMPLATE.md" -Content @'
# Registro de cliente

> Minimizar datos personales. No guardar contraseñas, datos bancarios ni documentos de identidad.

## Identificación mínima
- Código de cliente:
- Nombre comercial o alias:
- Medio de contacto autorizado:
- Fecha de alta:

## Solicitud
- Servicio:
- Descripción del encargo:
- Referencias proporcionadas:
- Fecha acordada:

## Cotización y alcance
- Precio acordado:
- Moneda:
- Entregables:
- Revisiones incluidas:
- Condiciones aceptadas:

## Seguimiento
- Estado: Consulta / Cotizado / En curso / En revisión / Entregado / Cerrado
- Próxima acción:
- Fecha de entrega:

## Entrega y cierre
- Enlace de entrega:
- Confirmación de recepción:
- Observaciones:

## Privacidad
Registrar únicamente lo necesario para prestar el servicio. Eliminar la ficha cuando deje de ser necesaria, salvo obligaciones legales o contables aplicables.
'@

New-PrivateTemplate -RelativePath "04-LICENSES/LICENSE-TEMPLATE.md" -Content @'
# Ficha de licencia

> Plantilla administrativa; no sustituye revisión jurídica profesional.

## Partes
- Titular / licenciante:
- Cliente / licenciatario:
- Fecha:
- Identificador de licencia:

## Activo licenciado
- Nombre del activo:
- Versión:
- Descripción:
- Evidencia de titularidad / procedencia:

## Permisos concedidos
- Uso permitido:
- Número de usuarios / servidores:
- Uso comercial:
- Modificaciones permitidas:
- Distribución permitida:

## Restricciones
- Reventa:
- Redistribución:
- Reclamación de autoría:
- Ingeniería inversa:
- Otras:

## Vigencia y terminación
- Inicio:
- Duración:
- Renovación:
- Causas de terminación:

## Pago y soporte
- Precio y moneda:
- Estado de pago:
- Soporte incluido:

## Aceptación
- Método de aceptación:
- Fecha:
- Evidencia / referencia:

## Revisión
Revisar jurisdicción, derechos de terceros, límites de responsabilidad y normativa de consumo antes de usar esta licencia con clientes.
'@

New-PrivateTemplate -RelativePath "05-BUSINESS/SERVICES-AND-PRICING.md" -Content @'
# ArthurHAV | Servicios y precios

> Mantener precios y condiciones actualizados. No incluir credenciales ni datos bancarios.

## Servicios
| Servicio | Descripción | Precio base | Tiempo estimado |
|---|---|---:|---|
| Overlays | Diseño para streaming | Por definir | Por definir |
| Banners y portadas | Gráficos para redes y canales | Por definir | Por definir |
| Pantallas de stream | Starting Soon / En Vivo / Offline | Por definir | Por definir |
| Identidad visual | Logo y elementos de marca | Por definir | Por definir |
| Discord | Creación, configuración y organización | Por definir | Por definir |
| Minecraft | Configuración y personalización de servidores | Por definir | Por definir |

## Políticas comerciales
- Anticipos:
- Revisiones incluidas:
- Entrega de archivos fuente:
- Cancelaciones y reembolsos:
- Derechos de uso y licencia:
- Soporte posterior:

## Registro de cambios
| Fecha | Cambio | Responsable |
|---|---|---|
'@

New-PrivateTemplate -RelativePath "06-ARCHIVE/README.md" -Content @'
# Archivo histórico ArthurHAV

Guardar aquí registros de proyectos finalizados y versiones históricas que todavía deban conservarse.

Antes de archivar:
1. Confirmar que no contiene credenciales ni datos innecesarios.
2. Eliminar borradores y datos personales que ya no sean necesarios.
3. Cifrar el documento con age.
4. Conservar solo el archivo cifrado en respaldos remotos.
'@

Write-Host ""
Write-Host "Estructura local de ArthurHAV Private Center preparada." -ForegroundColor Cyan
Write-Host "IMPORTANTE: las plantillas son texto claro local. Cifralas con scripts/private-docs.ps1 antes de respaldarlas." -ForegroundColor Yellow
Write-Host "No se sobrescribio ningun archivo que ya existiera."
