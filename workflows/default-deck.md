# Default Deck Workflow

This is the canonical orchestrated workflow for normal PPT delivery work in `ppt-agent`.

## Purpose

Use this workflow when the user wants a deck, a deck revision, or visual QA on a generated deck.

## Stages

1. `ppt-orchestrator`
2. `ppt-researcher` when topic, facts, or evidence are still weak
3. `ppt-story-architect`
4. `ppt-slide-writer`
5. `ppt-design-director`
6. `ppt-asset-curator` when real assets are required
7. `ppt-orchestrator` emits `.ppt-workflow/PPT-MASTER-PROMPT.md`
8. user runs `ppt-master`
9. `ppt-visual-verifier`
10. `ppt-quality-reviewer` when optional non-visual QA is requested

## Canonical Runtime Artifacts

- `.ppt-workflow/RESEARCH.md`
- `.ppt-workflow/DATA-DASHBOARD.xlsx` when needed
- `.ppt-workflow/CONTENT.md`
- `.ppt-workflow/DESIGN-SPEC.md`
- `.ppt-workflow/ASSET-MANIFEST.md` when needed
- `.ppt-workflow/PPT-MASTER-PROMPT.md`
- `.ppt-workflow/VISUAL-REVIEW.md`
- `.ppt-workflow/REVIEW.md` when needed

## Role Boundaries

- `ppt-agent` owns orchestration, research, story, copy, design brief, asset curation, and review
- `ppt-master` owns visual realization and editable PPTX generation
- `ppt-template-designer` is out of scope for this workflow
- `ppt-orchestrator` coordinates specialist stages but must not take over a specialist-owned artifact when that stage fails or is interrupted

## Integration Rules

- prefer repo-local `ppt-master/` paths over workspace-absolute paths
- prefer existing `ppt-master` templates before `free_design`
- prefer reusing selected-template bundled assets before external sourcing
- keep `CONTENT.md` and `DESIGN-SPEC.md` as the direct handoff contract into `ppt-master`
- `ppt-story-architect` and `ppt-slide-writer` must share one canonical `CONTENT.md` schema, with the writer extending the architect's outline in place
- do not introduce token registries or bridge layers as the primary build contract

## Review Loop

- content problem -> `ppt-slide-writer`
- design brief problem -> `ppt-design-director`
- asset problem -> `ppt-asset-curator`
- poor `ppt-master` output despite good upstream artifacts -> tighten `.ppt-workflow/PPT-MASTER-PROMPT.md` and regenerate

## Interruption Policy

- if a specialist stage is blocked by rate limits, tool failure, timeout, or missing runtime, stop at that stage
- do not let `ppt-orchestrator` backfill the missing specialist artifact
- report the interruption clearly and ask the user how to proceed before resuming the workflow
