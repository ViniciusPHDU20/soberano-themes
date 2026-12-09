# Soberano Themes — Catálogo Oficial da Loja GitHub

Repositório oficial de pacotes externos declarativos para o **Soberano Studio** (`soberano-theme-rs` ≥ `v1.8.0`).
Nenhum tema deste catálogo precisa recompilar binários Rust nem inflar o clone principal do `soberano-dotfiles`: o `Soberano Studio` baixa sob demanda apenas os temas que você escolher, valida o **SHA-256** antes de extrair e instala em `~/.local/share/soberano/themes/<slug>/`.

## Leva de Estreia — 5 Temas Multi-Borda (Dois Lados)

| Slug | Nome | Composição Multi-Borda | Geometria GTK4 |
| :--- | :--- | :--- | :--- |
| `obsidian-pillars` | **Obsidian Pillars** | Barra vertical esquerda + fita Cairo direita | `0px` monolítico · Mono |
| `kyoto-mirror` | **Kyoto Mirror** | Barra vertical **direita** + rodapé Shoji/Hanko na base | `6px` urushi · Serif |
| `aero-cockpit` | **Aero Cockpit** | Barra superior Wayle + ilhas inferiores `cockpit-bar-rs` | `4px` aviônica · Mono |
| `solaris-frame` | **Solaris Frame** | Barra inferior Cinema 2.39:1 + coroa meridiana no topo | `8px` bezel solar · Serif |
| `neon-gridline` | **Neon Gridline** | Carimbo técnico inferior + régua vetorial CAD no topo | `0px` grade CAD · Mono |

Todos os 5 temas obedecem integralmente às invariantes Soberano:
- **100% adaptáveis ao papel de parede** via Matugen (`bar.scss` sem cores `#hex` fixas);
- **Shaders GLSL `#version 300 es`** estáticos (0% GPU ociosa) com substituição dinâmica de `SOBERANO_ACCENT` / `SOBERANO_HIGHLIGHT`;
- **Layout Wayle 0.7.1 seguro** e **SHA-256 verificado** no `registry.json`.

## Como instalar pelo Soberano Studio ou terminal

```bash
# Interface visual (aba Loja · GitHub)
soberano-theme store

# Terminal
soberano-theme store list
soberano-theme store install obsidian-pillars --apply
soberano-theme store remove obsidian-pillars
```

## Como empacotar um tema novo

```bash
~/dotfiles/tools/pack-theme.sh ./themes/<slug> . https://raw.githubusercontent.com/ViniciusPHDU20/soberano-themes/main
```
