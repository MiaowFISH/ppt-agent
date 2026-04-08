# PPT-Master Integration Reference

This file defines the canonical repo-local integration points between `ppt-agent` and `ppt-master`.

## Canonical Paths

- `ppt-master/skills/ppt-master/SKILL.md`
- `ppt-master/skills/ppt-master/workflows/`
- `ppt-master/skills/ppt-master/references/`
- `ppt-master/skills/ppt-master/templates/layouts/layouts_index.json`
- `ppt-master/skills/ppt-master/templates/layouts/`
- `ppt-master/skills/ppt-master/templates/charts/charts_index.json`
- `ppt-master/skills/ppt-master/templates/icons/`

## Integration Rules

- treat `ppt-master/` as a repo-local submodule and the default source of templates, charts, icons, and generation references
- prefer `layouts_index.json` for template lookup before browsing template folders manually
- inspect the chosen template folder for bundled logos, SVG references, and decorative assets before external sourcing
- use `ppt-master/skills/ppt-master/workflows/create-template.md` only for the manual reusable-template path
- do not assume `ppt-master` is available as an in-process subagent; handoff is prompt-first unless the user explicitly requests tighter automation

## Asset Reuse Order

1. user-provided assets
2. existing `.ppt-workflow/assets/`
3. bundled assets from the selected `ppt-master` template
4. approved first-party media
5. approved external sources
6. `ppt-master` image generation for items still marked `Pending`

Approved external acquisition should prefer reliable media retrieval methods such as `Pexels API`, `gallery-dl`, or already approved original media URLs. Do not treat generic web-search result image links as stable downloadable assets.

## Generation Boundary

- `ppt-agent` prepares and validates artifacts
- `ppt-master` performs visual design execution and PPTX generation
- if an agent must reason about direct `ppt-master` execution behavior, read `ppt-master/skills/ppt-master/SKILL.md` first
