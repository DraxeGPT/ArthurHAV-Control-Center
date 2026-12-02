# Cifrado de documentación privada

Esta guía configura un flujo local para mantener documentos privados cifrados aunque el repositorio GitHub sea público.

## Diseño de seguridad

- Herramienta: [age](https://age-encryption.org/), cifrado moderno con frase de contraseña.
- Los documentos cifrados se guardan como archivos `.age` dentro de `private-docs/`, también en subcarpetas.
- Los documentos en texto claro y archivos temporales dentro de `private-docs/` están excluidos mediante `.gitignore`.
- El script `scripts/private-docs.ps1` no contiene la contraseña ni la recibe como argumento: age la solicita interactivamente.
- El script resuelve rutas relativas desde la carpeta actual de PowerShell y acepta rutas absolutas.
- No se configura una contraseña por defecto y no se reutiliza ninguna contraseña publicada en chats.

**La frase de contraseña es la llave real.** Crea una frase larga, única y aleatoria (idealmente 5–7 palabras aleatorias o una contraseña generada de al menos 20 caracteres) y guárdala en un gestor de contraseñas. No la compartas conmigo ni la guardes en GitHub, archivos de configuración, capturas o notas sin cifrar.

## 1. Instalar age en Windows

Instala age desde su sitio oficial: <https://age-encryption.org/>. Descarga la versión para Windows desde sus releases oficiales y coloca `age.exe` en una carpeta incluida en `PATH`. También puedes usar un gestor de paquetes confiable si el paquete está disponible en tu sistema.

Abre una nueva PowerShell y comprueba:

```powershell
age --version
```

No descargues ejecutables de sitios de terceros ni desactives la protección de Windows para ejecutar un archivo bloqueado.

## 2. Inicializar ArthurHAV Private Center

Desde la raíz del repositorio, actualiza tu rama y ejecuta el inicializador:

```powershell
git pull origin arthurhav/branding
.\scripts\init-private-center.ps1
```

El inicializador crea esta estructura local y no sobrescribe plantillas que ya existan:

```text
private-docs/
  README.md
  01-MASTER/
    MASTER-INDEX.md
  02-PROJECTS/
    PROJECT-TEMPLATE.md
  03-CLIENTS/
    CLIENT-TEMPLATE.md
  04-LICENSES/
    LICENSE-TEMPLATE.md
  05-BUSINESS/
    SERVICES-AND-PRICING.md
  06-ARCHIVE/
    README.md
```

Las plantillas son archivos en texto claro para editar localmente. **No las agregues a Git ni las subas sin cifrar.** El `.gitignore` actualizado excluye las plantillas y permite agregar archivos `.age` tanto en la raíz como en subcarpetas.

## 3. Preparar un documento privado

Por ejemplo, abre el índice maestro:

```powershell
notepad .\private-docs\01-MASTER\MASTER-INDEX.md
```

Edita y guarda el archivo. Evita almacenar contraseñas, tokens, claves privadas, códigos de recuperación o datos personales innecesarios.

## 4. Cifrar un documento

Desde la raíz del repositorio:

```powershell
.\scripts\private-docs.ps1 -Mode Encrypt -InputFile .\private-docs\01-MASTER\MASTER-INDEX.md -OutputFile .\private-docs\01-MASTER\MASTER-INDEX.md.age
```

age pedirá una frase de contraseña y su confirmación. Escríbela directamente en el prompt de age, nunca como parte del comando.

Comprueba que el archivo `.age` se creó y que puedes descifrarlo antes de eliminar la copia de texto claro. El script no sobrescribe un archivo de salida existente.

## 5. Descifrar cuando necesites leerlo

Elige una carpeta local fuera del repositorio para evitar que el documento temporal termine en un commit:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\ArthurHAV-Private" | Out-Null
.\scripts\private-docs.ps1 -Mode Decrypt -InputFile .\private-docs\01-MASTER\MASTER-INDEX.md.age -OutputFile "$env:USERPROFILE\ArthurHAV-Private\MASTER-INDEX.md"
```

age pedirá la frase de contraseña. Cuando termines, elimina la copia temporal si ya no la necesitas y vacía la papelera si corresponde.

## 6. Verificar qué se puede subir

Antes de cada commit:

```powershell
git status --short
git check-ignore .\private-docs\01-MASTER\MASTER-INDEX.md
git check-ignore .\private-docs\01-MASTER\MASTER-INDEX.md.age
```

El primer `git check-ignore` debe mostrar la ruta del documento en texto claro. El segundo no debe mostrar nada. Después revisa cuidadosamente los archivos preparados:

```powershell
git add .\private-docs\01-MASTER\MASTER-INDEX.md.age
git diff --cached --name-only
```

Solo deben aparecer archivos `.age` y los archivos públicos de política que hayas decidido modificar. Nunca uses `git add -f` para forzar documentos en texto claro.

## 7. Subir el archivo cifrado

Solo después de verificar el cifrado y revisar el contenido preparado:

```powershell
git commit -m "docs: add encrypted ArthurHAV private center files"
git push origin arthurhav/branding
```

## 8. Reglas para compartir acceso

- Por defecto, nadie más recibe la frase de contraseña.
- Si decides vender acceso, entrega el archivo cifrado y la frase por canales separados y seguros.
- Para un cliente, crea preferiblemente una copia cifrada con una contraseña diferente. No reutilices tu clave maestra.
- Si compartes la misma frase maestra, el cliente podrá descifrar cualquier archivo protegido con ella.
- Si una frase se expone, crea una nueva y vuelve a cifrar los documentos; cambiar la frase no protege copias antiguas ya descargadas.

## Limitaciones importantes

- El repositorio público permite descargar los archivos cifrados. El cifrado protege el contenido, no los nombres, tamaños, fechas ni la existencia de los archivos.
- Si pierdes la frase de contraseña, no hay recuperación. Conserva una copia de seguridad segura.
- Borrar un documento en texto claro de un commit posterior no lo elimina del historial Git. Si alguna vez se subió texto sensible, considera que pudo quedar expuesto: rota las credenciales y evalúa limpiar el historial.
- Este sistema no convierte el repositorio en privado ni impide que otros descarguen los archivos cifrados.
- No almacenes contraseñas de cuentas, tokens activos, claves privadas de producción o datos personales de terceros si no es imprescindible. Para secretos operativos, usa un gestor de secretos.

