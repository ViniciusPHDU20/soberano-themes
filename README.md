# Soberano Themes — Loja Oficial (SHA-256)

Catálogo oficial de temas **100% originais em todas as camadas** sob demanda para o [Soberano](https://github.com/ViniciusPHDU20/soberano) (*Desktop Wayland em Rust*, `v2.0.0+`). Nenhum tema entra no repositório base do usuário até ser escolhido na aba **Loja · GitHub** do `Soberano Studio` (`Super + Ctrl + B`) ou via CLI `soberano-theme-rs store`.

## Padrão Anti-Reskin (Obrigatório)

Todo tema deste catálogo segue o contrato em `soberano/docs/THEME-CRAFT-STANDARD.md`:
- **Zero asset reaproveitado**: layout Wayle próprio, `bar.scss` standalone, `hud_mode` Cairo exclusivo, wallpaper 16:9 inédito, shader `#version 300 es` adaptativo, pack de **10+ sons DSP em Opus próprio** (`sounds/*.opus`), **cursor vetorial exclusivo** (`Hyprcursor` + `Xcursor`), **emblema SVG próprio** (`emblem.svg`), **curva de animação declarativa** (`[animation]`) e **família tipográfica exclusiva** (49/49 fontes distintas entre os 23 temas nativos e os 26 temas da Loja).
- **100% adaptável ao wallpaper**: zero hex hardcoded em `bar.scss`, shader com `SOBERANO_ACCENT` / `SOBERANO_HIGHLIGHT`, HUD Cairo recarregando `~/.config/gtk-4.0/colors.css` ao vivo, seção `[ui]` completa e botão discreto `custom-updates` integrado em todos os 26 temas do catálogo.
- **Verificação estrita**: pacotes `.tar.zst` determinísticos com SHA-256 no `registry.json`, bloqueio contra execução de shell em `[wayle.modules.*]`/`[animation]` e teste real em VM Arch limpa com inspeção visual 1920×1080.

## Catálogo Atual (26 Arquiteturas 100% Originais)

### Onda 1 · `v3.0.0` (5 Arquiteturas Base)

| Slug | Nome | Arquitetura | HUD Cairo | Fonte Exclusiva | Som DSP (10× Opus) | Cursor Exclusivo |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `aero-cockpit` | **Aero Cockpit** | Quad-Corner Viewfinder (0 barra cheia) | `viewfinder` | `Source Code Pro` | Aviônica orbital (VHF + tríade) | `Soberano-AeroCockpit` |
| `obsidian-pillars` | **Obsidian Pillars** | Torres Duplas (trilho esq + torre 64px dir) | `telemetry-tower` | `Fira Code` | Ressonância modal basalto/sub-bass | `Soberano-ObsidianPillars` |
| `kyoto-mirror` | **Kyoto Mirror** | Cápsulas Assimétricas (4 cantos livres) | `bezel-pill` | `Crimson Pro` | Koto Karplus-Strong + gotas d'água | `Soberano-KyotoMirror` |
| `solaris-frame` | **Solaris Frame** | Broadsheet topo + ticker base | `editorial-ticker` | `Gentium Plus` | Harmônica de cristal φ (432 Hz) | `Soberano-SolarisFrame` |
| `neon-gridline` | **Neon Gridline** | L-Frame Industrial topo + espinha esq | `lframe-rail` | `Hack` | Synth-CAD FM metálico | `Soberano-NeonGridline` |

### Onda 2 · `v3.2.0` (20 Arquiteturas Reconstruídas — Materiais Claros, Analógicos & Valve, requer Soberano `v2.1.6+`)

| Slug | Nome | Polaridade & Material | HUD Cairo | Fonte Exclusiva | Som DSP (10× Opus) | Cursor Exclusivo |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `yamanote-shinjuku` | **Yamanote Shinjuku** | Claro · Esmalte branco 2px + faixa JR 42px | `yamanote-station` | `IPAexGothic` | Sinos de estação ferroviária JR | `Soberano-YamanoteShinjuku` |
| `ruled-looseleaf` | **Ruled Looseleaf** | Claro · Papel pautado + margem carmim | `ruled-marginalia` | `iMWritingDuo Nerd Font` | Folhear papel + marimba seca | `Soberano-RuledLooseleaf` |
| `teenage-field` | **Teenage Field** | Claro · Alumínio OP-1 + escopo OLED | `op1-scope` | `GeistMono Nerd Font` | Click encoder + síntese OP-1 | `Soberano-TeenageField` |
| `eink-broadsheet` | **E-Ink Broadsheet** | Claro · Jornal Carta 1px + fólio 26px | `eink-folio` | `Caladea` | Batida mecânica de tipo tipográfico | `Soberano-EinkBroadsheet` |
| `celadon-porcelain` | **Celadon Porcelain** | Claro · Porcelana jade + carimbo hanco | `celadon-seal` | `Junicode` | Tigela cerâmica ressonante | `Soberano-CeladonPorcelain` |
| `alpine-sunlit` | **Alpine Sunlit** | Claro · Granito suíço + bússola esquerda | `alpine-compass` | `Overpass` | Sino alpino + transiente cristalino | `Soberano-AlpineSunlit` |
| `acrylic-studio-clean` | **Acrylic Studio Clean** | Claro/Escuro · Três ilhas de vidro (Atrium) + Control Center nativo + dashboard tríptico próprio (`v3.2.1`) | `acrylic-rings` | `VictorMono Nerd Font` | Gota cristalina em acrílico | `Soberano-AcrylicStudioClean` |
| `city17-combine` | **City 17 Citadel** | Escuro · Concreto Overwatch + tag | `combine-citadel` | `IBM Plex Mono` | Chirp metálico Combine | `Soberano-City17Combine` |
| `aperture-overgrown` | **Aperture Overgrown** | Escuro · Laje oliva Portal 2 + placa | `aperture-overgrown` | `Arimo Nerd Font` | Chime científico + trava pneumática | `Soberano-ApertureOvergrown` |
| `black-mesa-hev` | **Black Mesa HEV** | Escuro · Asas Lambda + barras HEV Mk.IV | `hev-biosuit` | `3270 Nerd Font` | Bipe HEV triplo + pulso Geiger | `Soberano-BlackMesaHev` |
| `counter-strike-tactical` | **Counter-Strike Tactical** | Escuro · Dock A/B/MID + retícula radar | `cs-tactical` | `0xProto Nerd Font` | Trava tática + ping de radar | `Soberano-CsTactical` |
| `dota-ancients` | **Dota Ancients** | Escuro · 3 ilhas + orbes Radiant/Dire | `ancient-battle` | `Charis` | Trompa grave + acorde cristalino | `Soberano-DotaAncients` |
| `mannco-tf2` | **Mann Co. TF2** | Escuro · Latão Badlands + manômetro PSI | `mannco-brass` | `Carlito` | Apito a vapor + bigorna | `Soberano-ManncoTf2` |
| `cassette-80s` | **Cassette Deck 80s** | Escuro · Console direito + fita VU 28px | `cassette-deck` | `BigBlueTerm437 Nerd Font` | Coro Juno analógico + trava fita | `Soberano-Cassette80s` |
| `cyanotype-cad-pro` | **Cyanotype CAD Pro** | Escuro · Prancha cianotipia + selo topo | `cad-schematic` | `CommitMono Nerd Font` | Compasso CAD + plotter | `Soberano-CyanotypeCadPro` |
| `amber-vfd-rack` | **Amber VFD Rack** | Escuro · Vidro fumê + analisador VFD 28px | `vfd-spectrum` | `Hasklug Nerd Font` | Sino de filamento + relé a vácuo | `Soberano-AmberVfdRack` |
| `copper-astrolabe` | **Copper Astrolabe** | Escuro · Cobre verdigris + astrolábio | `copper-astrolabe` | `Hurmit Nerd Font` | Escapamento + sino de bronze | `Soberano-CopperAstrolabe` |
| `phosphor-matrix` | **Phosphor P39 Matrix** | Escuro · CRT P39 sem caixa + traço XY | `phosphor-matrix` | `D2KodingLigature Nerd Font` | Varredura vetorial P39 | `Soberano-PhosphorMatrix` |
| `terracotta-clay` | **Terracotta Clay** | Escuro · Argila fosca + gnômon solar | `terracotta-sundial` | `Monaspace Argon` | Percussão vaso terracota udu | `Soberano-TerracottaClay` |
| `arctic-sonar` | **Arctic Hydrophone** | Escuro · Ilhas glaciais + fita hidrofone | `hydrophone-strip` | `GoMono Nerd Font` | Ping hidrofone sub-glacial | `Soberano-ArcticSonar` |
| `seraphim-ophanim` | **Seraphim Ophanim** | Escuro/Claro · Coroa catedral dourada + roda Ophanim | `ophanim-halo` | `Libertinus Serif` | Carrilhão catedral + coro harmônico + harpa | `Soberano-SeraphimOphanim` |

## Dashboards Próprios por Tema (`[dashboard] profile`)

Todos os 26 temas do catálogo declaram `[dashboard] profile = "<slug>"` no `theme.toml`. O `soberano-dashboard-rs` resolve o perfil de forma declarativa (silhueta, paleta/raio/tipografia, canvas Cairo próprio e ancoragem contra a borda viva da barra Wayle). Clientes antigos ignoram a seção; temas base e pacotes antigos continuam no arquétipo histórico.

| Série | Versão | Perfis de dashboard |
| :--- | :--- | :--- |
| Série 1 | `v3.1.1` | `aero-cockpit`, `obsidian-pillars`, `kyoto-mirror`, `solaris-frame`, `neon-gridline` |
| Série 2 | `v2.1.1` (Acrylic `v3.2.1`) | `yamanote-shinjuku`, `ruled-looseleaf`, `teenage-field`, `eink-broadsheet`, `celadon-porcelain`, `alpine-sunlit`, `city17-combine`, `aperture-overgrown`, `black-mesa-hev`, `counter-strike-tactical`, `dota-ancients`, `mannco-tf2`, `cassette-80s`, `cyanotype-cad-pro`, `amber-vfd-rack`, `copper-astrolabe`, `phosphor-matrix`, `terracotta-clay`, `arctic-sonar`, `acrylic-studio-clean` (`acrylic-atrium`) |
| Série 3 | `v1.0.0` | `seraphim-ophanim` |

## Miniaturas Próprias no Menu de Temas (`preview`)

Todos os 26 pacotes carregam `preview.webp` (480×270, captura real da sessão com o dashboard aberto) e declaram `preview = "preview.webp"` no `theme.toml`. O card local do tema instalado na aba **Temas** e o card da **Loja · GitHub** (via `previews/<slug>.webp` do catálogo) usam essa miniatura própria em vez do wallpaper cru. O Acrylic Studio Clean também publica `preview-dark.webp` para o modo escuro. Os 23 temas oficiais do Soberano usam `assets/theme-previews/theme-NN.webp` no `soberano-theme-rs` (fallback para o wallpaper quando o pack não existe).

## Uso via CLI

```bash
soberano-theme-rs store list
soberano-theme-rs store install kyoto-mirror --apply
soberano-theme-rs store remove kyoto-mirror
```
