# ArthurHAV Control Center

ArthurHAV Control Center es una personalización visual y de organización basada en PhoneBox. Conserva la arquitectura, los widgets y el agente de escritorio del proyecto original; esta rama añade la identidad visual ArthurHAV y plantillas de páginas para organizar los controles.

## Identidad visual

- Fondo principal: `#09060F`
- Violeta principal: `#9D00FF`
- Violeta secundario: `#7000DD`
- Lavanda: `#C084FC`
- Estilo: oscuro, gaming premium y cyber-neón.

## Plantillas ArthurHAV incluidas

Las plantillas se encuentran en `agent/PhoneBox.Agent/templates.json` y aparecen en el selector de páginas del editor de PhoneBox.

| Plantilla | Contenido |
|---|---|
| ArthurHAV · Home | Reloj, reproducción multimedia y métricas básicas |
| ArthurHAV · System | Gráficas de CPU/GPU, memoria y detalles de GPU |
| ArthurHAV · Gaming | Biblioteca de juegos, actividad de Steam y medidores |
| ArthurHAV · Streaming | Escenas, mezclador y controles de OBS |
| ArthurHAV · Audio | Mezclador de aplicaciones, micrófono, salidas y reproductor |
| ArthurHAV · Creator | Discord, controles, aplicaciones y accesos directos |
| ArthurHAV · AI Center | Sesiones de IA, cuotas y actividad de GitHub |

## Cómo aplicar una plantilla

1. Inicia el agente de escritorio y abre su editor de diseño.
2. En la sección de páginas, elige **New page** para crear una página o **Replace** para sustituir los widgets de una página existente.
3. Selecciona la plantilla ArthurHAV que quieras utilizar.
4. Guarda los cambios de diseño y deja que el teléfono sincronice la configuración.

Las plantillas son distribuciones de widgets existentes. No instalan OBS, Steam, Discord ni servicios de IA, y no sustituyen la configuración necesaria en el agente de escritorio. Cada control solo funcionará si el programa, dispositivo, permiso o integración correspondiente está disponible y configurado.

## Alcance de esta personalización

- La personalización de colores establece violeta como acento predeterminado; las preferencias de apariencia que el usuario configure pueden seguir prevaleciendo.
- Las plantillas no crean funciones nuevas ni simulan datos.
- Los widgets originales y la conexión entre Android y el agente de escritorio se conservan.
- La licencia original MIT y sus avisos deben mantenerse junto con las modificaciones.

## Créditos y licencia

Este proyecto deriva de [PhoneBox](https://github.com/ersinkoc/phonebox), de Ersin KOÇ. Consulta el archivo `LICENSE` de la raíz para los términos completos de la licencia original. Las modificaciones de marca y las plantillas ArthurHAV se mantienen separadas de la autoría del proyecto base.
## Identidad en la aplicación

- El panel Android muestra el título **ArthurHAV Control Center**.
- El nombre de la aplicación Android y su acceso rápido usan la marca ArthurHAV.
- El editor de escritorio muestra **ArthurHAV Control Center** y usa violeta como color de acento predeterminado.
- Los nombres técnicos internos del agente y las integraciones originales se conservan para reducir cambios innecesarios en la compatibilidad.


## App icon, Android launch appearance, and Windows agent

- The Android launcher icon now uses a compact ArthurHAV monitor mark in lavender and white on a deep-violet surface.
- The Quick Settings tile uses a simplified matching monitor symbol.
- Android's native launch/window background, status bar, and navigation bar use the brand background color (#09060F), including the Android 9+ theme variant.
- The Windows agent's product metadata identifies it as ArthurHAV Control Center by ArthurHAV. Its tray menu heading and English fallback tooltip use the ArthurHAV name.
- The original embedded Windows tray icon file (phonebox.ico) is retained for now; it is a binary asset and has not yet been replaced. The original technical project identifiers and connection behavior remain unchanged.
