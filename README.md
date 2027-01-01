# Homebrew tap

```sh
brew tap ottocmdmaster/apps https://github.com/ottocmdmaster/homebrew_apps.git
brew trust ottocmdmaster/apps
brew install --cask ottocmdmaster/apps/vertex3d
brew install --cask ottocmdmaster/apps/grafic
```

| Cask | Popis |
|---|---|
| `vertex3d` | [Vertex 3D](https://github.com/ottocmdmaster/vertex3D) – 3D modelář s Claude v bočním panelu (macOS 13+, Apple Silicon) |
| `grafic` | [GRaFic](https://github.com/ottocmdmaster/GRaFic) – výroba pluginů GRF pro OpenTTD (macOS 14+) |

| Balíček | Popis |
|---|---|
| `grfcodec` | [GRFCodec](https://github.com/OpenTTD/grfcodec) – sestavuje a rozebírá GRF, nainstaluje se s GRaFic sám |
| `nml` | [NML](https://github.com/OpenTTD/nml) – překladač zdrojáků GRF (`nmlc`), nainstaluje se s GRaFic sám |

Aktualizace: `brew update && brew upgrade --cask vertex3d` (nebo `grafic`). Odinstalace: `brew uninstall --cask vertex3d`.

Číslo verze v casku se aktualizuje samo do cca půl hodiny po novém sestavení (workflow `verze`).
