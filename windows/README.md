# Windows — Opción recomendada: usar el lanzador

Versión Windows de este repo.

- Lanzador/es en raíz: `GestionPagina.cmd`, `GestionPagina.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\gestion-pagina-windows.ps1 --list
 windows\gestion-pagina-windows.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
