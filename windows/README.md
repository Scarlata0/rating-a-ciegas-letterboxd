# Nuvio links on Windows

Nuvio understands `nuvio://` links, but its Windows installer doesn't register them, so the extension's **Go to Nuvio** button does nothing until something does. This launcher registers them for your user (no administrator needed) and closes the Nuvio that was open before opening the film, because Nuvio would otherwise open a second window. Anything playing in it stops.

1. Install [Nuvio](https://nuvio.tv).
2. Download `NuvioLauncher.cs` and `install.ps1` from this folder into the same folder.
3. In that folder, run `powershell -ExecutionPolicy Bypass -File install.ps1`. Add `-Uninstall` to undo it.

## Español

Nuvio entiende los enlaces `nuvio://`, pero su instalador de Windows no los registra, así que el botón **Go to Nuvio** no hace nada hasta que algo lo haga. Este lanzador los registra para tu usuario (sin ser administrador) y cierra el Nuvio que estuviera abierto antes de abrir la película, porque si no Nuvio abriría otra ventana. Si estabas viendo algo en él, se corta.

1. Instala [Nuvio](https://nuvio.tv).
2. Descarga `NuvioLauncher.cs` e `install.ps1` de esta carpeta en una misma carpeta.
3. En esa carpeta, ejecuta `powershell -ExecutionPolicy Bypass -File install.ps1`. Con `-Uninstall` se deshace.
