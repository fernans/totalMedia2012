# totalMedia2012

Historical interactive installation project combining a Flash/AIR sphere interface, a Shiva3D presentation, ARToolKit marker tracking and a small TCP-to-keyboard bridge.

This repository is published for educational and documentary purposes only. It is not a production-ready product and comes with no warranty.

## Project overview

The installation is organized into three applications that were used together:

- `esfera/` — Adobe AIR/Flash application. It renders a video-textured sphere, uses TUIO touch events, reads `config.xml`, and sends navigation keys to a local TCP server on port `1234`.
- `forma/` — Shiva3D presentation and 3D scene. The main runtime is `forma/forma/circulos.exe`; scene data, textures and audio are under `forma/forma/data/`.
- `receptor/` — Receptor layer. It contains an ARToolKit/C++ application in `receptor/doc/` and a VB.NET Windows Forms bridge in `receptor/ReceptorVB/`. The bridge listens on TCP port `1234` and injects keyboard events into the active application.

The original project used a webcam/table with ARToolKit markers, a touch surface (TUIO), and synchronized 3D/video content.

## Requirements

- Windows. The original binaries are from the Windows XP/7 era and may need compatibility adjustments on modern systems.
- Adobe AIR 2.5 / Flash runtime for the sphere application.
- Shiva3D runtime for `forma`.
- .NET Framework and Visual Studio tooling for `ReceptorVB`.
- ARToolKit, OpenGL, GLUT/FLTK and the bundled native dependencies for `receptor/doc`.
- A webcam and printed ARToolKit markers to use the receptor application.

## Large assets

Large binaries are not stored directly in the Git repository. Download the release assets and place them at the paths below.

### `totalMedia2012-assets.zip`

| Entry | Destination |
| --- | --- |
| `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.f4v` | `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.f4v` |
| `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.mp4` | `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.mp4` |
| `receptor/doc/newShiva/Lib/S3DClient_Windows.lib` | `receptor/doc/newShiva/Lib/S3DClient_Windows.lib` |

This archive is approximately 600 MB compressed.

### `totalMedia2012-assets-docs.zip`

| Entry | Destination |
| --- | --- |
| `esfera/docs/TEXTURA_BOLA_v3.rar` | `esfera/docs/TEXTURA_BOLA_v3.rar` |
| `forma/docs/Forma3D_Presentation_DSW_2012.zip` | `forma/docs/Forma3D_Presentation_DSW_2012.zip` |
| `esfera/docs/esfera_texturas_v3.zip` | `esfera/docs/esfera_texturas_v3.zip` |
| `esfera/docs/esfera_texturas_v2.zip` | `esfera/docs/esfera_texturas_v2.zip` |
| `esfera/docs/elementos_para_esfera.zip` | `esfera/docs/elementos_para_esfera.zip` |

This archive is approximately 1.16 GB compressed.

### Sphere video duplicate

The same `TEXTURA_BOLA` video appears in several historical folders. The canonical copy packaged in the release assets is:

`esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.f4v`

It is byte-identical to:

- `esfera/dev/TEXTURA_BOLA.f4v`
- `esfera/release/TEXTURA_BOLA.f4v`
- `_release_/TEXTURA_BOLA.f4v`

To run the development build, copy the canonical video to `esfera/dev/TEXTURA_BOLA.f4v`. Generated release bundles such as `_release_/` and `esfera/release/` are intentionally excluded from the repository.

## Running the applications

1. Download and extract the release assets into the repository root, preserving the paths shown above.
2. Start the presentation with `forma/forma/circulos.exe`.
3. Build `receptor/ReceptorVB/ReceptorVB.sln` in Visual Studio and start the resulting `ReceptorVB.exe`. The `bin/` and `obj/` build outputs are not included in the repository.
4. Start the sphere application with `esfera/dev/esfera.exe`. If you have kept a local generated release bundle, you may also use `esfera/release/esfera.exe`; generated bundles are not part of the repository.
5. For marker tracking, run `receptor/doc/mesa.exe` and verify the camera configuration in `receptor/doc/config.xml` and `receptor/doc/Data/camera_para.dat`.

The sphere sends commands to `127.0.0.1:1234` by default. The receptor must be running before the sphere attempts to connect.

## Repository notes

- `esfera/` contains ActionScript sources, Adobe AIR configuration, a Flash project, TUIO support and texture/documentation material.
- `forma/` contains Shiva3D scene data, images, audio, `circulos.exe`, and the supporting runtime DLLs.
- `receptor/doc/` contains the ARToolKit/C++ `mesa` project, marker data, camera calibration, and third-party references.
- `receptor/ReceptorVB/` contains the VB.NET TCP listener and keyboard-injection bridge.
- `receptor/implementar/` and build folders such as `bin/`, `obj/`, `Release/`, `ipch/` are generated outputs and are not part of the source distribution.
- `receptor/ReceptorVB/ReceptorVB/ReceptorVB_ClaveTemporal.pfx` is a signing certificate and is intentionally excluded.
- Private correspondence and local log files are intentionally excluded.
- `receptor/doc/clsocket/clsocket.lib` is excluded because it embeds a private build path; the library can be rebuilt from the included `clsocket` sources.
- Third-party references such as TUIO, GLT, TinyXML, clsocket, zlib, ARToolKit, HotkeyNet and the Shiva3D SDK retain their own licenses and authorship.

## License

Original project content is released under the Creative Commons Attribution-NonCommercial 4.0 International license. See `LICENSE`.

Third-party components, libraries, SDKs and bundled tools keep their original licenses. Do not redistribute them as if they were covered by this project's license.

## Educational use and no warranty

This material is shared for study, preservation and educational reference. It may contain obsolete dependencies, hard-coded historical configuration and platform-specific binaries. Use it at your own risk. The authors provide no warranty and accept no liability for damage, data loss or legal issues resulting from its use.

This publication was prepared without adding AI-generated code, images, audio or video. No AI-generated content was used to replace the original project material.

---

# totalMedia2012 (Español)

Proyecto histórico de instalación interactiva que combina una esfera en Flash/AIR, una presentación en Shiva3D, seguimiento de marcadores con ARToolKit y un pequeño puente TCP que convierte mensajes en pulsaciones de teclado.

Este repositorio se publica únicamente con fines educativos y documentales. No es un producto listo para producción y se entrega sin garantías.

## Descripción general

La instalación se organiza en tres aplicaciones que se usaban en conjunto:

- `esfera/` — Aplicación Adobe AIR/Flash. Muestra una esfera con textura de video, usa eventos táctiles TUIO, lee `config.xml` y envía teclas de navegación a un servidor TCP local en el puerto `1234`.
- `forma/` — Presentación y escena 3D en Shiva3D. El ejecutable principal es `forma/forma/circulos.exe`; los datos de escena, texturas y audio están en `forma/forma/data/`.
- `receptor/` — Capa receptora. Incluye una aplicación ARToolKit/C++ en `receptor/doc/` y un puente VB.NET Windows Forms en `receptor/ReceptorVB/`. El puente escucha en el puerto TCP `1234` e inyecta eventos de teclado en la aplicación activa.

El montaje original usaba una cámara/webcam y una mesa con marcadores ARToolKit, una superficie táctil (TUIO) y contenido 3D/video sincronizado.

## Requisitos

- Windows. Los binarios originales son de la época de Windows XP/7 y pueden necesitar ajustes de compatibilidad en sistemas modernos.
- Adobe AIR 2.5 / runtime de Flash para la aplicación de la esfera.
- Runtime de Shiva3D para `forma`.
- .NET Framework y Visual Studio para `ReceptorVB`.
- ARToolKit, OpenGL, GLUT/FLTK y las dependencias nativas incluidas para `receptor/doc`.
- Una webcam y marcadores ARToolKit impresos para usar la aplicación de recepción.

## Recursos grandes

Los binarios grandes no se guardan directamente en el repositorio Git. Descargue los recursos de la release y colóquelos en las rutas indicadas.

### `totalMedia2012-assets.zip`

| Entrada | Destino |
| --- | --- |
| `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.f4v` | `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.f4v` |
| `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.mp4` | `esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.mp4` |
| `receptor/doc/newShiva/Lib/S3DClient_Windows.lib` | `receptor/doc/newShiva/Lib/S3DClient_Windows.lib` |

Este archivo ocupa aproximadamente 600 MB comprimido.

### `totalMedia2012-assets-docs.zip`

| Entrada | Destino |
| --- | --- |
| `esfera/docs/TEXTURA_BOLA_v3.rar` | `esfera/docs/TEXTURA_BOLA_v3.rar` |
| `forma/docs/Forma3D_Presentation_DSW_2012.zip` | `forma/docs/Forma3D_Presentation_DSW_2012.zip` |
| `esfera/docs/esfera_texturas_v3.zip` | `esfera/docs/esfera_texturas_v3.zip` |
| `esfera/docs/esfera_texturas_v2.zip` | `esfera/docs/esfera_texturas_v2.zip` |
| `esfera/docs/elementos_para_esfera.zip` | `esfera/docs/elementos_para_esfera.zip` |

Este archivo ocupa aproximadamente 1,16 GB comprimido.

### Duplicado del video de la esfera

El mismo video `TEXTURA_BOLA` aparece en varias carpetas históricas. La copia canónica incluida en los recursos de la release es:

`esfera/docs/esfera_texturas_v3/TEXTURA_BOLA_v3.f4v`

Es idéntica byte a byte a:

- `esfera/dev/TEXTURA_BOLA.f4v`
- `esfera/release/TEXTURA_BOLA.f4v`
- `_release_/TEXTURA_BOLA.f4v`

Para ejecutar la versión de desarrollo, copie el video canónico en `esfera/dev/TEXTURA_BOLA.f4v`. Los paquetes de release generados, como `_release_/` y `esfera/release/`, se excluyen intencionalmente del repositorio.

## Ejecución de las aplicaciones

1. Descargue y extraiga los recursos de la release en la raíz del repositorio, manteniendo las rutas indicadas.
2. Inicie la presentación con `forma/forma/circulos.exe`.
3. Compile `receptor/ReceptorVB/ReceptorVB.sln` en Visual Studio e inicie el `ReceptorVB.exe` resultante. Las salidas de compilación `bin/` y `obj/` no se incluyen en el repositorio.
4. Inicie la aplicación de la esfera con `esfera/dev/esfera.exe`. Si conserva localmente un bundle de release generado, también puede usar `esfera/release/esfera.exe`; los bundles generados no forman parte del repositorio.
5. Para el seguimiento de marcadores, ejecute `receptor/doc/mesa.exe` y revise la configuración de cámara en `receptor/doc/config.xml` y `receptor/doc/Data/camera_para.dat`.

La esfera envía comandos a `127.0.0.1:1234` por defecto. El receptor debe estar en ejecución antes de que la esfera intente conectarse.

## Notas del repositorio

- `esfera/` contiene fuentes ActionScript, configuración de Adobe AIR, proyecto Flash, soporte TUIO y material de texturas/documentación.
- `forma/` contiene datos de escena Shiva3D, imágenes, audio, `circulos.exe` y las DLL del runtime.
- `receptor/doc/` contiene el proyecto ARToolKit/C++ `mesa`, datos de marcadores, calibración de cámara y referencias de terceros.
- `receptor/ReceptorVB/` contiene el escuchador TCP en VB.NET y el puente de inyección de teclado.
- `receptor/implementar/` y las carpetas de compilación como `bin/`, `obj/`, `Release/` e `ipch/` son salidas generadas y no forman parte de la distribución de fuentes.
- `receptor/ReceptorVB/ReceptorVB/ReceptorVB_ClaveTemporal.pfx` es un certificado de firma y se excluye intencionalmente.
- La correspondencia privada y los archivos de log locales se excluyen intencionalmente.
- `receptor/doc/clsocket/clsocket.lib` se excluye porque contiene una ruta de compilación privada; la biblioteca puede recompilarse desde las fuentes incluidas de `clsocket`.
- Las referencias de terceros como TUIO, GLT, TinyXML, clsocket, zlib, ARToolKit, HotkeyNet y el SDK de Shiva3D conservan sus propias licencias y autoría.

## Licencia

El contenido original del proyecto se publica bajo la licencia Creative Commons Atribución-NoComercial 4.0 Internacional. Consulte `LICENSE`.

Los componentes de terceros, bibliotecas, SDK y herramientas incluidas conservan sus licencias originales. No se deben redistribuir como si estuvieran cubiertos por la licencia de este proyecto.

## Uso educativo y ausencia de garantías

Este material se comparte para estudio, preservación y referencia educativa. Puede contener dependencias obsoletas, configuración histórica codificada a mano y binarios específicos de plataforma. Úselo bajo su propio riesgo. Los autores no ofrecen garantías ni asumen responsabilidad por daños, pérdida de datos o problemas legales derivados de su uso.

Esta publicación se preparó sin agregar código, imágenes, audio o video generados por IA. No se utilizó contenido generado por IA para reemplazar el material original del proyecto.
