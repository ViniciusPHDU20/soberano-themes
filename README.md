# Soberano Themes — Loja Oficial (SHA-256)

Catálogo oficial de temas **100% originais em todas as camadas** sob demanda para o [Soberano](https://github.com/ViniciusPHDU20/soberano) (*Desktop Wayland em Rust*, `v2.0.0+`). Nenhum tema entra no repositório base do usuário até ser escolhido na aba **Loja · GitHub** do `Soberano Studio` (`Super + Ctrl + B`) ou via CLI `soberano-theme-rs store`.

## Padrão Anti-Reskin (Obrigatório)

Todo tema deste catálogo segue o contrato em `soberano/docs/THEME-CRAFT-STANDARD.md`:
- **Zero asset reaproveitado**: layout Wayle próprio, `bar.scss` standalone, `hud_mode` Cairo exclusivo, wallpaper 16:9 inédito, shader `#version 300 es` adaptativo, pack de **10 sons DSP em Opus próprio** (`sounds/*.opus`), **cursor vetorial exclusivo** (`Hyprcursor` + `Xcursor`), **emblema SVG próprio** (`emblem.svg`), **curva de animação declarativa** (`[animation]`) e **família tipográfica exclusiva** (28/28 fontes distintas entre os 23 temas nativos e os 5 da Loja).
- **100% adaptável ao wallpaper**: zero hex hardcoded em `bar.scss`, shader com `SOBERANO_ACCENT` / `SOBERANO_HIGHLIGHT`, HUD Cairo recarregando `~/.config/gtk-4.0/colors.css` ao vivo e seção `[ui]` completa.
- **Verificação estrita**: pacotes `.tar.zst` determinísticos com SHA-256 no `registry.json`, bloqueio contra execução de shell em `[wayle.modules.*]`/`[animation]` e teste real em VM Arch limpa com inspeção visual 1920×1080.

## Catálogo Atual (Onda 1 · v3.0.0 — 5 Arquiteturas 100% Originais)

| Slug | Nome | Arquitetura | HUD Cairo | Fonte Exclusiva | Som DSP (10× Opus) | Cursor Exclusivo |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `aero-cockpit` | **Aero Cockpit** | Quad-Corner Viewfinder (0 barra cheia) | `viewfinder` | `Source Code Pro` | Aviônica orbital (VHF + tríade) | `Soberano-AeroCockpit` |
| `obsidian-pillars` | **Obsidian Pillars** | Torres Duplas (trilho esq + torre 64px dir) | `telemetry-tower` | `Fira Code` | Ressonância modal basalto/sub-bass | `Soberano-ObsidianPillars` |
| `kyoto-mirror` | **Kyoto Mirror** | Cápsulas Assimétricas (4 cantos livres) | `bezel-pill` | `Crimson Pro` | Koto Karplus-Strong + gotas d'água | `Soberano-KyotoMirror` |
| `solaris-frame` | **Solaris Frame** | Broadsheet topo + ticker base | `editorial-ticker` | `Gentium Plus` | Harmônica de cristal φ (432 Hz) | `Soberano-SolarisFrame` |
| `neon-gridline` | **Neon Gridline** | L-Frame Industrial topo + espinha esq | `lframe-rail` | `Hack` | Synth-CAD FM metálico | `Soberano-NeonGridline` |

## Uso via CLI

```bash
soberano-theme-rs store list
soberano-theme-rs store install kyoto-mirror --apply
soberano-theme-rs store remove kyoto-mirror
```
