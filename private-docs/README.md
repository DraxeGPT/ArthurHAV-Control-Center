# Documentación privada de ArthurHAV

Este directorio está pensado para almacenar **copias cifradas** de documentos privados. No guardes aquí archivos en texto claro.

## Política de acceso

- Propietario y custodio: ArthurHAV.
- Acceso predeterminado: únicamente el propietario que conozca la frase de contraseña.
- Compartir con clientes: solo si el propietario lo autoriza expresamente y entrega la clave por un canal separado.
- La visibilidad pública del repositorio no debe cambiar esta política.

## Formato

Los documentos se cifran con [age](https://age-encryption.org/) en modo de frase de contraseña. El archivo resultante usa la extensión `.age`. La frase de contraseña no se almacena en este repositorio ni en el script.

Consulta [Cifrado de documentación privada](../docs/PRIVATE-DOCUMENTATION.md) para instalar age y usar el script de Windows.

**Aviso:** un archivo `.age` dentro de un repositorio público sigue siendo descargable. Su contenido está cifrado, pero el nombre, tamaño, fecha de commit y otros metadatos pueden ser visibles. No subas información cuya mera existencia o metadatos deban permanecer secretos.
