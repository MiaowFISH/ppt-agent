# PPT Workflow Conventions

## Workspace

- keep workflow artifacts under `.ppt-workflow/` unless the user explicitly chooses another location
- keep source definitions under `.opencode/agents/`
- keep reusable design references under `design/`
- keep helper scripts under `scripts/`

## Default Artifacts

- `.ppt-workflow/RESEARCH.md`
- `.ppt-workflow/DATA-DASHBOARD.xlsx` when the deck is data-heavy
- `.ppt-workflow/CONTENT.md`
- `.ppt-workflow/DESIGN-SPEC.md`
- `.ppt-workflow/ASSET-MANIFEST.md`
- `.ppt-workflow/VISUAL-REVIEW.md`
- `.ppt-workflow/REVIEW.md` when optional non-visual QA is used
- `.ppt-workflow/assets/`
- `.ppt-workflow/build/`
- `.ppt-workflow/rendered-slides/`

## Cross-Agent Rules

- approved upstream artifacts are constraints, not suggestions
- facts, assumptions, and recommendations must be clearly separated
- unresolved blockers must be named explicitly
- prefer the smallest sufficient workflow for the request; do not route every stage if the task is a narrow revision
- subagents must not call other subagents directly
- subagents must return findings, blockers, and recommended context back to `ppt-orchestrator`, which owns all routing and rework planning

## Content Stability Marker

When `ppt-slide-writer` believes the copy is ready for design/build decisions, it should mark this in `CONTENT.md` with:

`content_stable: true`

If major copy uncertainty remains, use:

`content_stable: false`
