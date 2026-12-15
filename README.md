# Soberano Themes — Loja Oficial (SHA-256)

Catálogo oficial de temas **100% originais em todas as camadas** sob demanda para o [Soberano](https://github.com/ViniciusPHDU20/soberano) (*Desktop Wayland em Rust*, `v2.0.0+`). Nenhum tema entra no repositório base do usuário até ser escolhido na aba **Loja · GitHub** do `Soberano Studio` (`Super + Ctrl + B`) ou via CLI `soberano-theme-rs store`.

## Padrão Anti-Reskin (Obrigatório)

Todo tema deste catálogo segue o contrato em `soberano/docs/THEME-CRAFT-STANDARD.md`:
- **Zero asset reaproveitado**: layout Wayle próprio, `bar.scss` standalone, `hud_mode` Cairo exclusivo, wallpaper 16:9 inédito, shader `#version 300 es` adaptativo, pack de **10 sons DSP em Opus próprio** (`sounds/*.opus`), **cursor vetorial exclusivo** (`Hyprcursor` + `Xcursor`), **emblema SVG próprio** (`emblem.svg`), **curva de animação declarativa** (`[animation]`) e **família tipográfica exclusiva** (48/48 fontes distintas entre os 23 temas nativos e os 25 temas da Loja).
- **100% adaptável ao wallpaper**: zero hex hardcoded em `bar.scss`, shader com `SOBERANO_ACCENT` / `SOBERANO_HIGHLIGHT`, HUD Cairo recarregando `~/.config/gtk-4.0/colors.css` ao vivo e seção `[ui]` completa.
- **Verificação estrita**: pacotes `.tar.zst` determinísticos com SHA-256 no `registry.json`, bloqueio contra execução de shell em `[wayle.modules.*]`/`[animation]` e teste real em VM Arch limpa com inspeção visual 1920×1080.

## Catálogo Atual (25 Arquiteturas 100% Originais)

### Onda 1 · `v3.0.0` (5 Arquiteturas Base)

| Slug | Nome | Arquitetura | HUD Cairo | Fonte Exclusiva | Som DSP (10× Opus) | Cursor Exclusivo |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `aero-cockpit` | **Aero Cockpit** | Quad-Corner Viewfinder (0 barra cheia) | `viewfinder` | `Source Code Pro` | Aviônica orbital (VHF + tríade) | `Soberano-AeroCockpit` |
| `obsidian-pillars` | **Obsidian Pillars** | Torres Duplas (trilho esq + torre 64px dir) | `telemetry-tower` | `Fira Code` | Ressonância modal basalto/sub-bass | `Soberano-ObsidianPillars` |
| `kyoto-mirror` | **Kyoto Mirror** | Cápsulas Assimétricas (4 cantos livres) | `bezel-pill` | `Crimson Pro` | Koto Karplus-Strong + gotas d'água | `Soberano-KyotoMirror` |
| `solaris-frame` | **Solaris Frame** | Broadsheet topo + ticker base | `editorial-ticker` | `Gentium Plus` | Harmônica de cristal φ (432 Hz) | `Soberano-SolarisFrame` |
| `neon-gridline` | **Neon Gridline** | L-Frame Industrial topo + espinha esq | `lframe-rail` | `Hack` | Synth-CAD FM metálico | `Soberano-NeonGridline` |

### Onda 2 · `v3.1.0` (20 Novas Arquiteturas — Universo Valve & Originais, requer Soberano `v2.1.5+`)

| Slug | Nome | Arquitetura | HUD Cairo | Fonte Exclusiva | Som DSP (10× Opus) | Cursor Exclusivo |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `city17-combine` | **City 17 Combine** | Trilho Overwatch 36px esq + telemetria dir | `combine-citadel` | `Cascadia Code` | Chirp Combine + pulso sub-C17 | `Soberano-City17Combine` |
| `aperture-overgrown` | **Aperture Sector 7** | Barra oliva 0px topo + placa Câmara 01 base | `aperture-overgrown` | `Atkinson Hyperlegible` | Chime científico Aperture | `Soberano-ApertureOvergrown` |
| `black-mesa-hev` | **Black Mesa HEV** | Asas split Lambda topo + barra HEV base | `hev-biosuit` | `SpaceMono Nerd Font` | Telemetria HEV Mk.IV (bip/cascata) | `Soberano-BlackMesaHev` |
| `counter-strike-tactical` | **CS2 Tactical** | Dock tático inferior + radar topo esq | `cs-tactical` | `Montserrat` | Tático seco + pulso de radar | `Soberano-CounterStrikeTactical` |
| `dota-ancients` | **Dota Ancients** | 3 ilhas topo + orbes Radiant & cartas Dire | `ancient-battle` | `Cormorant Garamond` | Chime arcano + coro épico | `Soberano-DotaAncients` |
| `mannco-tf2` | **Mann Co. Badlands** | Barra latão base + medidor CP-01 topo | `mannco-brass` | `Ubuntu` | Latão industrial TF2 | `Soberano-ManncoTf2` |
| `quarantine-l4d2` | **Quarantine Parish** | Rail escuro topo + 4 slots Safe Room base | `saferoom-stash` | `Anonymous Pro` | Rádio/alarme Safe Room | `Soberano-QuarantineL4d2` |
| `zenith-xen` | **Zenith Xen** | Trilho direito + cristal flutuante esq | `xen-resonance` | `eurofurence` | Ressonância cristalina Xen | `Soberano-ZenithXen` |
| `ink-notebook` | **Ink Notebook** | Cápsulas sketch sombra dura topo + fichas base | `ink-marginalia` | `Fantasque Sans Mono` | Grafite/papel tátil | `Soberano-InkNotebook` |
| `cassette-80s` | **Cassette 80s** | Deck direito + carretéis giratórios base | `cassette-deck` | `Mononoki Nerd Font` | Tape wow/flutter FM 80s | `Soberano-Cassette80s` |
| `cad-blueprint` | **Master CAD Schematic** | Bloco ortogonal base + régua Vernier topo | `cad-schematic` | `Terminess Nerd Font` | Plotter/relé de prancha CAD | `Soberano-CadBlueprint` |
| `vortex-astro` | **Vortex Observatory** | Asas orbitais topo + astrolábio Kepler dir | `orbital-orrery` | `Linux Libertine` | Harmônica celestial | `Soberano-VortexAstro` |
| `brutalist-bauhaus` | **Brutalist Bauhaus** | Rail esquerdo 0px + poster geométrico dir | `bauhaus-poster` | `Lato` | Percussão concreto seco | `Soberano-BrutalistBauhaus` |
| `akira-kaneda` | **Akira Neo-Tokyo** | Dock centralizado base + tacômetro RPM topo esq | `tachometer-arc` | `Fira Mono` | Synth motor turbo Neo-Tokyo | `Soberano-AkiraKaneda` |
| `valkyrie-nord` | **Valkyrie Basalt** | Ilha topo centralizada + monólito rúnico esq | `runic-monolith` | `Inconsolata` | Ressonância nórdica/aço | `Soberano-ValkyrieNord` |
| `amber-oscilloscope` | **Amber Oscilloscope** | Barra lab chanfrada topo + CRT Lissajous dir | `crt-waveform` | `Open Sans` | Oscilador analógico fósforo | `Soberano-AmberOscilloscope` |
| `botanical-herbarium` | **Botanical Herbarium** | Pílula orgânica base + arco Art-Nouveau dir | `herbarium-arch` | `Nunito` | Harpa botânica leve | `Soberano-BotanicalHerbarium` |
| `magma-foundry` | **Magma Foundry** | Coluna basalto esq + medidor lingotes topo dir | `foundry-crucible` | `Roboto` | Bigorna/brasa industrial | `Soberano-MagmaFoundry` |
| `arctic-sonar` | **Arctic Hydrophone** | Ponte split topo + cascata hidrofone base | `hydrophone-strip` | `Source Sans 3` | Sonar abissal / gelo | `Soberano-ArcticSonar` |
| `velvet-vinyl` | **Velvet Vinyl Lounge** | Console Hi-Fi base + toca-discos 33⅓ topo esq | `vinyl-plinth` | `Source Serif 4` | Válvula quente + vinil lo-fi | `Soberano-VelvetVinyl` |

## Uso via CLI

```bash
soberano-theme-rs store list
soberano-theme-rs store install kyoto-mirror --apply
soberano-theme-rs store remove kyoto-mirror
```
