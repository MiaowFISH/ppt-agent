# PPT Workflow Conventions

## Workspace

- keep workflow artifacts under `.ppt-workflow/` unless the user explicitly chooses another location
- keep source definitions under `.opencode/agents/`
- keep canonical workflow contracts under `workflows/`
- keep reusable artifact skeletons under `templates/`
- keep reusable design and integration references under `references/`
- keep helper scripts under `scripts/`
- treat `ppt-master/` as the default repo-local submodule path for the external generation engine
- prefer repo-local `ppt-master/...` paths over workspace-absolute paths when referencing templates, workflows, or reusable assets

## Fixed Directories

- `workflows/default-deck.md`: canonical orchestrated deck workflow
- `workflows/manual-template-design.md`: canonical manual reusable-template workflow
- `templates/*.template.md`: reusable artifact skeletons and output shapes
- `references/ppt-master-integration.md`: repo-local integration rules for `ppt-master`
- `references/ppt-style-reference.md`: style and template-selection vocabulary

## Default Artifacts

- `.ppt-workflow/RESEARCH.md`
- `.ppt-workflow/DATA-DASHBOARD.xlsx` when the deck is data-heavy
- `.ppt-workflow/CONTENT.md`
- `.ppt-workflow/DESIGN-SPEC.md`
- `.ppt-workflow/ASSET-MANIFEST.md`
- `.ppt-workflow/PPT-MASTER-PROMPT.md`
- `.ppt-workflow/VISUAL-REVIEW.md`
- `.ppt-workflow/REVIEW.md` when optional non-visual QA is used
- `.ppt-workflow/assets/`
- `.ppt-workflow/rendered-slides/`

## Manual-Only Template Artifacts

- `.ppt-workflow/TEMPLATE-BRIEF.md`
- `.ppt-workflow/TEMPLATE-MASTER-PROMPT.md`

## Cross-Agent Rules

- approved upstream artifacts are constraints, not suggestions
- facts, assumptions, and recommendations must be clearly separated
- unresolved blockers must be named explicitly
- prefer the smallest sufficient workflow for the request; do not route every stage if the task is a narrow revision
- subagents must not call other subagents directly
- subagents must return findings, blockers, and recommended context back to `ppt-orchestrator`, which owns all routing and rework planning
- `ppt-template-designer` is manual-only and should not be inserted into the default orchestrated deck workflow
- `ppt-orchestrator` must not write or replace a specialist-owned artifact just because the specialist failed, timed out, or hit rate limits
- if a required stage is interrupted, stop and ask the user how to proceed instead of silently continuing with orchestrator-authored fallback content
- `ppt-story-architect` and `ppt-slide-writer` share one canonical `CONTENT.md` schema; the writer extends the architect's outline in place rather than replacing it

## Content Stability Marker

When `ppt-slide-writer` believes the copy is ready for `ppt-master` handoff decisions, it should mark this in `CONTENT.md` with:

`content_stable: true`

If major copy uncertainty remains, use:

`content_stable: false`
