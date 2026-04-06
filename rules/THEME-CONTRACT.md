# Theme Contract

`DESIGN-SPEC.md` is the source of truth for token-level design decisions.

It must expose these fields:
- `theme_id`
- `theme_source`: `registry` or `custom`
- `style_recipe_id`
- `recommended_build_path`
- `scenario_tags`
- palette tokens: `canvas_bg`, `surface_bg`, `text_primary`, `text_muted`, `accent_primary`, `accent_secondary`, `border_subtle`, and at least 4 chart colors
- typography tokens: `heading_font`, `body_font`, `number_font` when distinct, plus fallbacks
- recipe tokens: page margins, section gap, cluster gap, card padding, radius sizes, image radius, badge radius

Separate token decisions from layout decisions:
- `style recipe` is the shared token system
- `layout recipe` is the named slide composition pattern

Builder and reviewer rules:
- implement the approved tokens as written whenever the engine allows
- if the engine cannot represent a token exactly, choose the nearest faithful implementation and record the compromise
- do not silently invent a second palette, alternate font system, or mixed radius system
