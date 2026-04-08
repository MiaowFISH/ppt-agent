# PPT Workflow Research

## Current Architecture Snapshot

This note reflects the current `ppt-agent` direction after aligning the workflow to `ppt-master`.

Core decisions:
- `ppt-master` is the default PPT generation engine
- `ppt-agent` focuses on orchestration, upstream artifact quality, and post-generation visual verification
- `CONTENT.md` is the content truth source and should be written in a `ppt-master`-friendly slide structure
- `DESIGN-SPEC.md` is the project-level design brief and should be written for `ppt-master`, not as a token registry
- real asset sourcing stays inside `ppt-agent` through `ppt-asset-curator`
- reusable template creation is a separate manual workflow, not part of the default deck pipeline

## Default Deck Workflow

The default path is:

1. `ppt-orchestrator`
2. `ppt-researcher`
3. `ppt-story-architect`
4. `ppt-slide-writer`
5. `ppt-design-director`
6. `ppt-asset-curator` when real assets are needed
7. `ppt-orchestrator` emits `.ppt-workflow/PPT-MASTER-PROMPT.md`
8. user runs `ppt-master`
9. `ppt-visual-verifier`
10. `ppt-quality-reviewer` when optional non-visual QA is needed

What changed from earlier ideas:
- removed token-first workflow design
- removed `ppt-visual-planner` from the main path
- removed `ppt-deck-builder` from the main path
- renamed `ppt-layout-designer` to `ppt-design-director`
- renamed `ppt-asset-manager` to `ppt-asset-curator`
- replaced bridge-heavy integration with direct `ppt-master` handoff artifacts

## Role Boundaries

### `ppt-design-director`

This role does not build slides.
It defines the project-level design brief for `ppt-master`:
- whether to use an existing template or `free_design`
- which presentation modes each slide should emphasize
- density and layout guidance
- chart and image strategy
- anti-patterns to avoid

### `ppt-asset-curator`

This role handles real-world asset sourcing:
- user-provided assets
- approved first-party media
- approved external stock or public-source assets
- download, selection, traceability, and licensing notes

It complements `ppt-master` image generation instead of replacing it.

### `ppt-template-designer`

This role is manual-only.

Use it only when the team explicitly wants a new reusable `ppt-master` template asset.
It does not belong to the orchestrated deck workflow.

Its purpose is to produce:
- `.ppt-workflow/TEMPLATE-BRIEF.md`
- `.ppt-workflow/TEMPLATE-MASTER-PROMPT.md`

The user then runs the prompt in `ppt-master`'s template workflow.

## Why This Shape Won

Compared with the earlier local-first build ideas, this structure is better because:
- it keeps the strongest deck-generation capability in `ppt-master`
- it avoids maintaining a parallel builder stack inside `ppt-agent`
- it preserves `ppt-agent`'s strengths in research, writing, workflow control, and render-based QA
- it keeps reusable template work available without forcing it into every deck run

## Reference Inputs Still Worth Using

These local references still matter, but only as inspiration or vocabulary sources:
- `references/polished-documents-skills/` for style language and brand cues
- `ppt-master` template library for selection and design-pattern reference
- `ppt-master` create-template workflow for reusable template creation

They are no longer a reason to maintain a token registry or a local deck builder abstraction.

## Near-Term Guidance

Prefer improving these areas next:

1. strengthen `CONTENT.md` slide structure so `ppt-master` needs less guesswork
2. tighten `DESIGN-SPEC.md` language around per-slide presentation modes and image status
3. make `PPT-MASTER-PROMPT.md` more reproducible and less hand-edited
4. improve `VISUAL-REVIEW.md` classification of failures into content, design-brief, asset, or generation issues
5. refine the manual `ppt-template-designer` path only when repeated template requests reveal missing fields
