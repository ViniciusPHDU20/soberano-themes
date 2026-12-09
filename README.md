# Soberano Themes — Loja Oficial (SHA-256)

Catálogo oficial de temas **estruturalmente originais** sob demanda para o [Soberano](https://github.com/ViniciusPHDU20/soberano-dotfiles) (*Desktop Wayland em Rust*, `v1.9.0+`). Nenhum tema entra no repositório base do usuário até ser escolhido na aba **Loja · GitHub** do `Soberano Studio` (`Super + Ctrl + B`) ou via CLI `soberano-theme-rs store`.

## Padrão Anti-Reskin (Obrigatório)

Todo tema deste catálogo segue o contrato em `soberano-dotfiles/docs/THEME-CRAFT-STANDARD.md`:
- **Silhueta própria**: cada tema define seu `wayle_layout`, `[wayle.bar]`, `[wayle.modules.*]`, `replace_base_scss = true` e `hud_mode` dedicado — nunca reciclando a barra nem o HUD de outro preset.
- **100% adaptável ao wallpaper**: zero hex hardcoded em `bar.scss`, shader `#version 300 es` com `SOBERANO_ACCENT` / `SOBERANO_HIGHLIGHT`, HUD Cairo recarregando `~/.config/gtk-4.0/colors.css` ao vivo e seção `[ui]` completa.
- **Verificação estrita**: pacotes `.tar.zst` determinísticos com SHA-256 no `registry.json`, bloqueio de chaves de execução em `[wayle.modules.*]` e teste real em VM Arch limpa com inspeção visual 1920×1080.

## Catálogo Atual (Onda 1 · v2.0.0 — 5 Arquiteturas Inéditas)

| Slug | Nome | Arquitetura Exclusiva | HUD Cairo Dedicado |
| :--- | :--- | :--- | :--- |
| `aero-cockpit` | **Aero Cockpit** | **Quad-Corner Viewfinder** — 0 barra cheia; 4 cantos flutuantes (Topo Esq/Dir + Base Esq/Dir) deixando 95% da tela livre | `viewfinder` (sparklines ao vivo de CPU e Rede + RAM 16 segs + micro-EQ) |
| `obsidian-pillars` | **Obsidian Pillars** | **Dual-Tower Workstation** — trilho basalto flutuante à esquerda + torre de instrumentos `64px` na direita | `telemetry-tower` (gauges radiais 270° CPU/RAM + espectro PipeWire 14 bandas + waterfall vertical) |
| `kyoto-mirror` | **Kyoto Mirror** | **Cápsulas Assimétricas Flutuantes** — dock urushi centralizado na base + bisel vertical centralizado na direita (4 cantos 100% livres) | `bezel-pill` (mostrador horário com arco de segundos + 3 anéis concêntricos + pulso + selo Kanji) |
| `solaris-frame` | **Solaris Frame** | **Broadsheet Editorial + Ticker** — cabeçalho serifado flutuante no centro superior + ticker de dados na base | `editorial-ticker` (duplo sparkline largo CPU + Rede + colofão de sistema) |
| `neon-gridline` | **Neon Gridline** | **L-Frame Industrial Topo + Esquerda** — barra de comando flush no topo soldada em 45° à espinha vertical esquerda (`50px`) | `lframe-rail` (escada vertical 9 estações + colunas gêmeas CPU/RAM + inspetor rotacionado 90°) |

## Uso via CLI

```bash
soberano-theme-rs store list
soberano-theme-rs store install kyoto-mirror --apply
soberano-theme-rs store remove kyoto-mirror
```
