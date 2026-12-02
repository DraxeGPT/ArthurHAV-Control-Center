# Cifrado de documentación privada

Esta guía configura un flujo local para mantener documentos privados cifrados aunque el repositorio GitHub sea público.

## Diseño de seguridad

- Herramienta: [age](https://age-encryption.org/), cifrado moderno con frase de contraseña (modo passphrase/scrypt).
- Los documentos cifrados se guardan en `private-docs/*.age`.
- Los documentos en texto claro y archivos temporales de esa carpeta están excluidos mediante `.gitignore`.
- El script `scripts/private-docs.ps1` nunca contiene la contraseña ni la recibe como argumento: age la solicita interactivamente.
- No se configura una contraseña por defecto y no se reutiliza ninguna contraseña publicada en chats.

**La frase de contraseña es la llave real.** Crea una frase larga, única y aleatoria (idealmente 5–7 palabras aleatorias o una contraseña generada de al menos 20 caracteres) y guárdala en un gestor de contraseñas. No la compartas conmigo ni la guardes en GitHub, archivos de configuración, capturas o notas sin cifrar.

## 1. Instalar age en Windows

Instala age desde su sitio oficial: <https://age-encryption.org/>. Descarga la versión para Windows desde sus releases oficiales y coloca `age.exe` en una carpeta incluida en `PATH`. Después abre una nueva PowerShell y comprueba:

```powershell
age --version
```

No descargues ejecutables de sitios de terceros.

## 2. Preparar un documento privado

Desde la raíz del repositorio:

```powershell
New-Item -ItemType Directory -Force private-docs | Out-Null
notepad .\private-docs\mi-documentacion.md
```

Escribe el contenido privado y guarda el archivo. La carpeta está configurada para que los documentos en texto claro no se agreguen a Git por accidente.

## 3. Cifrar el documento

```powershell
.\scripts\private-docs.ps1 -Mode Encrypt -InputFile .\private-docs\mi-documentacion.md -OutputFile .\private-docs\mi-documentacion.md.age
```

age pedirá una frase de contraseña y su confirmación. Escríbela directamente en el prompt de age, nunca como parte del comando.

Comprueba que el archivo `.age` se creó y que puedes descifrarlo antes de borrar la copia de texto claro.

## 4. Descifrar cuando necesites leerlo

Elige una carpeta local fuera del repositorio para evitar que el documento temporal termine en un commit:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\ArthurHAV-Private" | Out-Null
.\scripts\private-docs.ps1 -Mode Decrypt -InputFile .\private-docs\mi-documentacion.md.age -OutputFile "$env:USERPROFILE\ArthurHAV-Private\mi-documentacion.md"
```

age pedirá la frase de contraseña. Cuando termines, elimina la copia temporal si ya no la necesitas y vacía la papelera si corresponde.

## 5. Subir el archivo cifrado

Solo después de verificar el cifrado:

```powershell
git status --short
git add .\private-docs\mi-documentacion.md.age
git commit -m "Add encrypted private ArthurHAV documentation"
git push origin arthurhav/branding
```

No ejecutes `git add -f` sobre documentos en texto claro. Antes de cada commit, revisa `git status` y los archivos staged.

## 6. Reglas para compartir acceso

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
- No almacenes aquí contraseñas de cuentas, tokens activos, claves privadas de producción o datos personales de terceros si no es imprescindible. Para secretos operativos, usa un gestor de secretos.

## Estructura

```text
private-docs/
  README.md                  # Política pública; no contiene secretos
  mi-documentacion.md.age    # Ejemplo de archivo cifrado que puedes añadir
scripts/
  private-docs.ps1           # Ayudante local de cifrado/descifrado
```
