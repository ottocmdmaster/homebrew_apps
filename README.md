# Homebrew tap

```sh
brew tap ottocmdmaster/apps https://github.com/ottocmdmaster/homebrew_apps.git
brew trust ottocmdmaster/apps
brew install --cask ottocmdmaster/apps/vertex3d
```

| Cask | Popis |
|---|---|
| `vertex3d` | [Vertex 3D](https://github.com/ottocmdmaster/vertex3D) – 3D modelář s Claude v bočním panelu (macOS 13+, Apple Silicon) |

Aktualizace: `brew update && brew upgrade --cask vertex3d`. Odinstalace: `brew uninstall --cask vertex3d`.

Číslo verze v casku se aktualizuje samo do cca půl hodiny po novém sestavení (workflow `verze`).
