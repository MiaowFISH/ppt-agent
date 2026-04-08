# Design Spec Contract

`DESIGN-SPEC.md` is the source of truth for deck-level handoff into `ppt-master`.

It should be written as a practical design brief, not a token registry.

It must expose these decisions:
- `template_mode`: `existing` or `free_design`
- `template_id` when an existing template is chosen
- target audience
- use case
- page count target or range
- design style and tone
- canvas format and viewBox guidance
- typography guidance
- layout principles and density guidance
- chart, table, and diagram preferences when relevant
- image resource list with `Existing`, `Pending`, or `Placeholder` status
- anti-patterns or non-negotiables

Suggested section shape:
- `## I. Project Information`
- `## II. Canvas Specification`
- `## III. Visual Theme`
- `## IV. Typography System`
- `## V. Layout Principles`
- `## VI. Icon Usage Specification` when relevant
- `## VII. Chart Reference List` when relevant
- `## VIII. Image Resource List`
- `## IX. Content Outline Cross-Check`
- `## X. Handoff Notes For ppt-master`

Rules:
- prefer existing `ppt-master` templates when they are good enough
- use `free_design` when the deck needs custom execution but not a new reusable template
- do not introduce `theme_id`, `style_recipe_id`, or other token-system requirements
- do not describe slide content vaguely; make per-slide presentation expectations explicit
- if a new reusable template is truly needed, flag it as a separate workflow instead of forcing it into the default path
