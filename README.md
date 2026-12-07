# Mirror Status
- GitHub: https://github.com/BENDER35/sc_fps_win_lin
- GitLab: https://gitlab.com/BENDER_5000/sc_fps_win_lin

This project is mirrored between GitHub and GitLab for backup and accessibility.


Instalador interactivo de **juegos FPS recomendados** para **Windows** y **Linux**, con documentación en **español**, **inglés** y **asturiano (bable)**, espejo automático bidireccional GitHub ⇄ GitLab y release distribuida en ZIP.

[![Mirror GitHub → GitLab](https://github.com/BENDER35/sc_fps_win_lin/actions/workflows/mirror-to-gitlab.yml/badge.svg)](https://github.com/BENDER35/sc_fps_win_lin/actions/workflows/mirror-to-gitlab.yml)
[![Pipeline GitLab → GitHub](https://gitlab.com/BENDER_5000/sc_fps_win_lin/badges/main/pipeline.svg)](https://gitlab.com/BENDER_5000/sc_fps_win_lin/-/pipelines)

- GitHub: <https://github.com/BENDER35/sc_fps_win_lin>
- GitLab: <https://gitlab.com/BENDER_5000/sc_fps_win_lin>

## Principios

- **Solo fuentes legales**: repositorios de tu distribución, Flathub, Steam, Epic y sitios oficiales de proyectos libres.
- **Sin cracks, sin claves, sin repositorios pirata**.
- **Nada se instala sin confirmación**: usa `--dry-run` / `-DryRun` para ver el plan antes de aplicarlo.
- **Idempotente**: volver a ejecutarlo no duplica instalaciones.

## Catálogo

| ID | Juego | Tipo | Linux | Windows |
|----|-------|------|-------|---------|
| `cs2` | Counter-Strike 2 | F2P | Steam (nativo) | Steam URI `730` |
| `tf2` | Team Fortress 2 | F2P | Steam (nativo) | Steam URI `440` |
| `apex` | Apex Legends | F2P | Steam + Proton | Steam URI `1172470` |
| `steam` | Cliente Steam | Lanzador | Gestor de paquetes | winget `Valve.Steam` |
| `epic` / `fortnite` | Epic / Fortnite | Lanzador + F2P | Heroic (Flatpak) | winget `EpicGames.EpicGamesLauncher` |
| `ea` | EA App | Lanzador | — | winget `ElectronicArts.EADesktop` |
| `valorant` | Valorant | F2P | No soportado (Vanguard) | Riot Client (enlace oficial) |
| `xonotic` | Xonotic | Libre | Paquete / Flatpak | Descarga oficial |
| `openarena` | OpenArena | Libre | Paquete | Descarga oficial |
| `warsow` | Warsow | Libre | Paquete | Descarga oficial |
| `urbanterror` | Urban Terror | Libre | Paquete | Descarga oficial |
| `unvanquished` | Unvanquished | Libre | Paquete | Descarga oficial |
| `redeclipse` | Red Eclipse | Libre | Paquete | Descarga oficial (Linux) |

## Inicio rápido

### Linux

```bash
git clone https://github.com/BENDER35/sc_fps_win_lin.git
cd sc_fps_win_lin
chmod +x install_fps.sh
./install_fps.sh --list --lang es
./install_fps.sh --dry-run --install cs2,xonotic --lang es
./install_fps.sh --install cs2,xonotic --lang es
```

Opciones: `--list`, `--check`, `--install ID[,ID...]`, `--all`, `--dry-run`, `--yes`, `--lang es|en|ast`, `--help`.

### Windows

PowerShell (5.1 o 7+):

```powershell
.\install_fps.ps1 -List -Lang es
.\install_fps.ps1 -All -DryRun -Yes -Lang es
.\install_fps.ps1 -Install cs2,tf2,steam -Lang es
```

Opciones: `-List`, `-Check`, `-Install ID[,ID...]`, `-All`, `-DryRun`, `-Yes`, `-Lang es|en|ast`, `-Version`, `-Help`.

> En Windows, el script usa `winget` para los lanzadores y la URI `steam://install/<appid>` para los juegos F2P de Steam. Si falta `winget`, instala **App Installer** desde Microsoft Store.

## Pruebas

```bash
make test          # bash -n + pruebas Linux + pruebas PowerShell (pwsh)
make lint          # shellcheck (si está disponible)
```

La batería de PowerShell (`tests/test_windows.ps1`) se ejecuta con `pwsh` y valida catálogo, simulación, idiomas, parámetros y códigos de salida.

## Espejo bidireccional

| Dirección | Mecanismo | Secreto necesario |
|-----------|-----------|-------------------|
| GitHub → GitLab | GitHub Actions `.github/workflows/mirror-to-gitlab.yml` | `GITLAB_TOKEN` (secreto del repo en GitHub) |
| GitLab → GitHub | GitLab CI `.gitlab-ci.yml` | `GH_TOKEN` (variable CI/CD en GitLab) |

El script `scripts/mirror.sh` empuja ramas y etiquetas **sin `--force`**, rechaza divergencias y evita bucles mediante el marcador `[mirror-skip]`. Modo verificación:

```bash
bash scripts/mirror.sh --to gitlab --verify
bash scripts/mirror.sh --to github --verify
```

## Documentación

- [Guía didáctica (español)](GUIA_DIDACTICA.md)
- [Guía didáctica (inglés)](GUIA_DIDACTICA_EN.md)
- [Guía didáctica (asturiano)](GUIA_DIDACTICA_AST.md)
- [README (inglés)](README_EN.md)
- [README (asturiano)](README_AST.md)
- [Notas de la release](RELEASE_NOTES.md)

## Licencia

MIT. Los juegos y sus servicios pertenecen a sus respectivos autores; este proyecto solo automatiza enlaces e instaladores oficiales.


## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.
