# Didactic guide: Gestor de Paginación Windows / Windows Page File Manager

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

## Goal

Learn how to use `GestionPagina.cmd` step by step, understand each option and verify the result.

## Before you start

Herramienta didáctica en PowerShell para consultar y configurar el archivo de paginación (pagefile.sys) de Windows.

## Step 1. Prepare the environment

```bash
git clone https://github.com/BENDER35/gestion-pagina-windows.git
cd gestion-pagina-windows
chmod +x GestionPagina.cmd
```

## Step 2. Test safely

Run the help or dry-run mode first (if available) and read the output:

```bash
./GestionPagina.cmd --help
```

## Step 3. Run a real case

```bash
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\GestionPagina.ps1
cd installer
makensis GestionPagina.nsi
```

## Step 4. Verify

- Check the generated files and terminal output.
- Run `git status` to confirm no unexpected changes.
- If something fails, rerun with `--help` and review the requirements.

## Exercises

1. Run the script with each main option and note the differences.
2. Change one parameter and explain how the result changes.
3. Restore the initial state with `git checkout -- .`.

## Troubleshooting

| Symptom | Action |
|---|---|
| `Permission denied` | `chmod +x GestionPagina.cmd` |
| Missing Python module | `python3 -m pip install <module>` |
| Mirror not syncing | Check `GITLAB_TOKEN` / `GH_TOKEN` secrets |

## Glossary

- **script**: file with instructions to automate a task.
- **mirror**: identical copy of the repository on another platform.
- **dry-run**: simulation that changes nothing.

For more context: Herramienta didáctica en PowerShell para consultar y configurar el archivo de paginación (pagefile.sys) de Windows..

## Appendix: Windows

1. Install WSL2 with `wsl --install` and work from the Ubuntu distribution.
2. To sync mirrors from PowerShell, set `GITLAB_TOKEN` or `GH_TOKEN` and run the corresponding `.ps1` in `scripts/`.
3. Verify with `git status` and `git ls-remote` on both platforms.
