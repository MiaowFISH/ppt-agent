# Local PPT Theme Registry

This file defines the starter themes and style recipes used by the local PPT workflow.

Use it as a stable design-system reference for:
- `ppt-orchestrator` when offering style options
- `ppt-layout-designer` when selecting a theme and token system
- `ppt-deck-builder` when implementing the approved design spec
- `ppt-visual-verifier` and `ppt-quality-reviewer` when checking theme and recipe compliance

## Operating Rules

1. Pick exactly one `theme_id` for the deck unless the user provides a strict brand system that requires a custom theme.
2. Pick exactly one primary `style_recipe_id` for the deck. Do not switch recipes slide to slide.
3. Carry the chosen theme and recipe into `DESIGN-SPEC.md` as explicit tokens.
4. Treat `style recipe` and `layout recipe` as different concepts.

Definitions:
- `style recipe`: shared radius, spacing, padding, and density tokens such as `sharp`, `soft`, `rounded`, or `pill`
- `layout recipe`: a slide composition pattern such as hero-left, stat-grid, or split-comparison

## Required Theme Contract

When a deck uses a registry theme, `DESIGN-SPEC.md` should expose:

```md
## Theme Contract
- theme_id: consulting-sharp
- theme_source: registry
- style_recipe_id: sharp
- recommended_build_path: officecli-pptx
- scenario_tags: board-update, proposal, KPI-heavy

### Palette Tokens
- canvas_bg: #FFFFFF
- surface_bg: #F7F9FC
- text_primary: #051C2C
- text_muted: #425466
- accent_primary: #2251FF
- accent_secondary: #7AA7FF
- border_subtle: #D9E1EA
- chart_1: #2251FF
- chart_2: #4F6BFF
- chart_3: #8A9BFF
- chart_4: #C7D2FF

### Typography Tokens
- heading_font: Avenir Next, Helvetica Neue, Aptos, Arial, sans-serif
- body_font: Helvetica Neue, Aptos, Calibri, Arial, sans-serif
- number_font: Avenir Next, Helvetica Neue, Aptos, Arial, sans-serif

### Style Recipe Tokens
- page_margin_x_in: 0.35
- page_margin_y_in: 0.30
- section_gap_in: 0.32
- cluster_gap_in: 0.18
- card_padding_in: 0.14
- radius_sm_in: 0.00
- radius_md_in: 0.03
- radius_lg_in: 0.05
- image_radius_in: 0.00
- badge_radius_in: 0.02
```

## Quick Scenario Mapping

| Scenario | First choice | Second choice |
|---|---|---|
| Board update / consulting report | `consulting-sharp` | `executive-midnight` |
| Executive strategy / confidential review | `executive-midnight` | `consulting-sharp` |
| SaaS / tech product / sales narrative | `tech-stripe` | `product-rounded` |
| Product launch / marketing / friendly demo | `product-rounded` | `tech-stripe` |
| Training / education / onboarding | `product-rounded` | `consulting-sharp` |

## Starter Themes

### Theme: `consulting-sharp`

- mood: precise, premium, analytical
- scenario_tags: board-update, consulting, proposal, diligence, KPI-heavy
- recommended_build_path: `officecli-pptx`
- compatible_style_recipes: `sharp`, `soft`
- default_style_recipe: `sharp`

Palette tokens:
- `canvas_bg`: `#FFFFFF`
- `surface_bg`: `#F7F9FC`
- `text_primary`: `#051C2C`
- `text_muted`: `#425466`
- `accent_primary`: `#2251FF`
- `accent_secondary`: `#7AA7FF`
- `border_subtle`: `#D9E1EA`
- `chart_1`: `#2251FF`
- `chart_2`: `#4F6BFF`
- `chart_3`: `#8A9BFF`
- `chart_4`: `#C7D2FF`

Typography tokens:
- `heading_font`: `Avenir Next, Helvetica Neue, Aptos, Arial, sans-serif`
- `body_font`: `Helvetica Neue, Aptos, Calibri, Arial, sans-serif`
- `number_font`: `Avenir Next, Helvetica Neue, Aptos, Arial, sans-serif`

Usage notes:
- best for dense executive decks, proposal decks, and chart-forward slides
- keep accent usage disciplined and grid structure strong
- avoid playful illustration styles or oversized rounded cards

### Theme: `executive-midnight`

- mood: calm, high-trust, strategic
- scenario_tags: executive-report, board, strategy, confidential, transformation
- recommended_build_path: `officecli-pptx`
- compatible_style_recipes: `soft`, `sharp`
- default_style_recipe: `soft`

Palette tokens:
- `canvas_bg`: `#0B1020`
- `surface_bg`: `#121A2F`
- `text_primary`: `#F5F7FB`
- `text_muted`: `#B7C0D4`
- `accent_primary`: `#6EA8FE`
- `accent_secondary`: `#7DE2D1`
- `border_subtle`: `#253250`
- `chart_1`: `#6EA8FE`
- `chart_2`: `#7DE2D1`
- `chart_3`: `#F9C74F`
- `chart_4`: `#C792EA`

Typography tokens:
- `heading_font`: `Inter, Aptos, Segoe UI, Arial, sans-serif`
- `body_font`: `Inter, Aptos, Calibri, Arial, sans-serif`
- `number_font`: `Inter, Aptos, Segoe UI, Arial, sans-serif`

Usage notes:
- best for strategy reviews, sensitive updates, or leadership briefings that benefit from dark-mode polish
- keep data density moderate and preserve generous contrast
- avoid low-contrast tinted overlays or overly decorative gradients

### Theme: `tech-stripe`

- mood: modern, product-led, crisp
- scenario_tags: SaaS, product, sales, GTM, investor, API, roadmap
- recommended_build_path: `officecli-pitch-deck`
- compatible_style_recipes: `soft`, `pill`
- default_style_recipe: `soft`

Palette tokens:
- `canvas_bg`: `#F6F9FC`
- `surface_bg`: `#FFFFFF`
- `text_primary`: `#0A2540`
- `text_muted`: `#425466`
- `accent_primary`: `#635BFF`
- `accent_secondary`: `#00D4FF`
- `border_subtle`: `#D8E1EB`
- `chart_1`: `#635BFF`
- `chart_2`: `#00D4FF`
- `chart_3`: `#7A73FF`
- `chart_4`: `#7FD3ED`

Typography tokens:
- `heading_font`: `Inter, Avenir Next, Aptos, Arial, sans-serif`
- `body_font`: `Inter, Aptos, Calibri, Arial, sans-serif`
- `number_font`: `Inter, Avenir Next, Aptos, Arial, sans-serif`

Usage notes:
- best for SaaS storytelling, product strategy, sales narratives, and polished launch materials
- supports stat callouts, code-like screenshots, and clean product cards
- avoid legacy-corporate tables with heavy borders

### Theme: `product-rounded`

- mood: friendly, polished, approachable
- scenario_tags: product-launch, marketing, education, onboarding, customer-story
- recommended_build_path: `officecli-pitch-deck`
- compatible_style_recipes: `rounded`, `pill`
- default_style_recipe: `rounded`

Palette tokens:
- `canvas_bg`: `#FFFDF8`
- `surface_bg`: `#FFFFFF`
- `text_primary`: `#1F2937`
- `text_muted`: `#667085`
- `accent_primary`: `#FF6B6B`
- `accent_secondary`: `#6C63FF`
- `border_subtle`: `#E7E2D8`
- `chart_1`: `#FF6B6B`
- `chart_2`: `#6C63FF`
- `chart_3`: `#FFB703`
- `chart_4`: `#2EC4B6`

Typography tokens:
- `heading_font`: `Inter, Nunito Sans, Aptos, Arial, sans-serif`
- `body_font`: `Inter, Aptos, Calibri, Arial, sans-serif`
- `number_font`: `Inter, Avenir Next, Aptos, Arial, sans-serif`

Usage notes:
- best for user-friendly decks, demos, onboarding, and visually warmer launch narratives
- pair with cleaner illustrations, screenshots, or people/product context imagery
- avoid ultra-dense tables or overly sharp geometric treatments

## Style Recipes

### Recipe: `sharp`

- density: compact
- use_case: analytical, data-heavy, consulting-style decks
- page_margin_x_in: `0.35`
- page_margin_y_in: `0.30`
- section_gap_in: `0.32`
- cluster_gap_in: `0.18`
- card_padding_in: `0.14`
- radius_sm_in: `0.00`
- radius_md_in: `0.03`
- radius_lg_in: `0.05`
- image_radius_in: `0.00`
- badge_radius_in: `0.02`
- chart_style: thin gridlines, disciplined label density, square callout cards
- table_style: clear column rules, restrained fills, strong alignment

### Recipe: `soft`

- density: balanced
- use_case: business, strategy, executive, and general-purpose decks
- page_margin_x_in: `0.42`
- page_margin_y_in: `0.36`
- section_gap_in: `0.42`
- cluster_gap_in: `0.22`
- card_padding_in: `0.18`
- radius_sm_in: `0.05`
- radius_md_in: `0.08`
- radius_lg_in: `0.12`
- image_radius_in: `0.08`
- badge_radius_in: `0.05`
- chart_style: lighter frames, balanced whitespace, subtle fills
- table_style: softer banding, lighter separators, comfortable row height

### Recipe: `rounded`

- density: spacious
- use_case: product, marketing, demo, and education decks
- page_margin_x_in: `0.50`
- page_margin_y_in: `0.42`
- section_gap_in: `0.58`
- cluster_gap_in: `0.30`
- card_padding_in: `0.24`
- radius_sm_in: `0.10`
- radius_md_in: `0.15`
- radius_lg_in: `0.25`
- image_radius_in: `0.15`
- badge_radius_in: `0.08`
- chart_style: larger data markers, generous labels, soft panels
- table_style: card-like tables, clear grouping, limited border noise

### Recipe: `pill`

- density: airy
- use_case: launch, keynote-like, brand-forward, and high-polish decks
- page_margin_x_in: `0.60`
- page_margin_y_in: `0.50`
- section_gap_in: `0.72`
- cluster_gap_in: `0.36`
- card_padding_in: `0.30`
- radius_sm_in: `0.20`
- radius_md_in: `0.30`
- radius_lg_in: `0.50`
- image_radius_in: `0.25`
- badge_radius_in: `0.15`
- chart_style: simplified axis treatment, strong highlight color, minimal clutter
- table_style: avoid dense tables; prefer grouped cards or split comparisons

## Recipe Guardrails

- use one primary style recipe for the full deck
- if a cover or section-divider accent bends the recipe slightly, call it out explicitly in `DESIGN-SPEC.md`
- do not mix `sharp` cards with `pill` badges on routine content slides
- if the deck is metrics-heavy, prefer `sharp` or `soft`
- if the deck depends on friendly product storytelling, prefer `rounded` or `pill`
