# Plataformas y espejo — Opción recomendada: usar el lanzador

Este repo forma parte del conjunto de repos de **BENDER35 (GitHub) / BENDER_5000 (GitLab)** con espejo **bidireccional automático** y versiones para **Windows**, **Android (APK)** y **Termux**.

## Espejo bidireccional GitHub <-> GitLab

| Dirección | Mecanismo | Archivo / ajuste |
|---|---|---|
| GitHub → GitLab | GitHub Action en cada push y cada 6 h + manual | `.github/workflows/mirror-to-gitlab.yml`, `scripts/mirror.sh --to gitlab` |
| GitLab → GitHub | *Push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo programado | `remote_mirrors` del proyecto + `.github/workflows/mirror-pull-gitlab.yml` |

Secretos/variables necesarios (solo nombres, nunca en el repo): en GitHub `GITLAB_SSH_KEY_B64` (deploy key SSH de GitLab con push, preferido por no caducar) o `GITLAB_TOKEN`/`GITLAB_MIRROR_TOKEN`; en GitLab `GH_TOKEN` / `GITHUB_TOKEN`. Los scripts no usan `--force`: si una rama divergió, el espejo avisa y no sobrescribe (resuélvelo con una fusión manual y vuelve a empujar).

Verificación sin escribir nada:

```bash
bash scripts/mirror.sh --to gitlab --verify
bash scripts/mirror.sh --to github --verify
```

## Windows

- Lanzador: `windows/gestion-pagina-windows.cmd` o `powershell -ExecutionPolicy Bypass -File windows\gestion-pagina-windows.ps1`
- Prueba de detección: `windows\gestion-pagina-windows.ps1 --list`
- Detectado en este repo: Windows (PowerShell/CMD) `GestionPagina.cmd`; .NET: —; lanzadores raíz: ['GestionPagina.cmd', 'GestionPagina.ps1']; Python: —.

## Android (APK) + Termux

- APK incluido: `android/gestion-pagina-windows.apk` (compilable con `bash android/build.sh`; requiere Android SDK build-tools 35.0.0, platform android-35 y JDK 21).
- La app es una WebView local con puente a Termux: pulsa «Ejecutar en Termux» (Termux desde F-Droid) para clonar/actualizar el repo y lanzar el programa.
- CLI Termux: `bash termux/gestion-pagina-windows.sh --install` · `--list` · `--run 1` [argumentos].

## Enlaces

- GitHub: https://github.com/BENDER35/gestion-pagina-windows
- GitLab: https://gitlab.com/BENDER_5000/gestion-pagina-windows
