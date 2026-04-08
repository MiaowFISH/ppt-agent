# PPT Agent Workflow

This repository contains a local, multi-agent PPT preparation and verification workflow built around `ppt-master` as the default generation engine.

It keeps three layers separate:
- workflow orchestration and agent contracts
- runtime artifacts prepared for `ppt-master`
- local references and helper scripts used for review or asset work

## Repository Layout

### Integrated Submodule
- `ppt-master/`: git submodule for the external PPT generation engine, template library, and reusable assets consumed by this workflow

### Core Workflow
- `.opencode/agents/`: specialist agent definitions for research, story, slide writing, design direction, asset curation, visual verification, optional non-visual review, and a manual-only reusable template designer
- `.opencode/opencode.json`: agent model and runtime configuration
- `workflows/`: canonical workflow contracts for normal deck delivery and manual reusable-template creation
- `templates/`: reusable artifact skeletons for runtime files such as `CONTENT.md`, `DESIGN-SPEC.md`, and `PPT-MASTER-PROMPT.md`
- `references/`: long-lived project references, including `ppt-master` integration guidance and style-selection references
- `scripts/`: local workflow helper scripts such as PPT rendering
- `rules/`: shared workflow rules loaded through `.opencode/opencode.json`

### Local Skills
- `.agents/skills/`: reusable skills used by the workflow, including `officecli-pptx`, `officecli-pitch-deck`, `officecli-data-dashboard`, `morph-ppt`, and related document skills

### Research Notes
- `references/PPT-WORKFLOW-RESEARCH.md`: synthesis of external reference workflows and local enhancement ideas
- `references/ppt-master-integration.md`: canonical repo-local integration points into the vendored `ppt-master` submodule
- `references/ppt-style-reference.md`: style vocabulary and template-selection guidance grounded in the current `ppt-master` library

### Runtime Workspace
- `.ppt-workflow/`: working directory for a single deck run

This directory is intentionally treated as runtime state and is not committed by default. It may contain generated decks, downloaded assets, rendered slide images, and temporary planning artifacts.

## Setup

Clone and initialize submodules before using the workflow:

1. `git clone <repo-url>`
2. `git submodule update --init --recursive`

The default local `ppt-master` path is `./ppt-master`.
Workflow docs and agents should prefer this repo-local path over workspace-absolute paths.

## Fixed Directories

These directories are the stable homes for reusable workflow knowledge:

- `workflows/` for process contracts
- `templates/` for artifact skeletons
- `references/` for integration and style references

Subagents should prefer these fixed files over ad hoc guidance when both exist.

## Workflow Shape

The default pipeline is:

1. `ppt-orchestrator`
2. `ppt-researcher`
3. `ppt-story-architect`
4. `ppt-slide-writer`
5. `ppt-design-director`
6. `ppt-asset-curator` when real assets are needed
7. `ppt-orchestrator` emits `PPT-MASTER-PROMPT.md` for the user to run in `ppt-master`
8. `ppt-visual-verifier`
9. `ppt-quality-reviewer` when optional non-visual QA is needed

`ppt-template-designer` is not part of this default pipeline.
It is a manual-only specialist used when the user explicitly wants to create a new reusable `ppt-master` template.

## Manual Template Workflow

Use `ppt-template-designer` only for reusable template creation.

Its outputs live under `.ppt-workflow/` and are separate from normal deck-generation artifacts:
- `TEMPLATE-BRIEF.md`
- `TEMPLATE-MASTER-PROMPT.md`

The intended path is:

1. user manually calls `ppt-template-designer`
2. the agent prepares `TEMPLATE-BRIEF.md`
3. the agent prepares `TEMPLATE-MASTER-PROMPT.md`
4. user runs the prompt in `ppt-master`'s template workflow

## Main Handoff Contract

The main contract is no longer token-based.

`CONTENT.md` should describe what each slide needs to communicate in a `ppt-master`-friendly structure.

`DESIGN-SPEC.md` should describe:
- whether to use an existing template or `free_design`
- template choice and rationale when applicable
- audience, use case, page-count target, and visual direction
- layout guidance, chart guidance, and image strategy
- image resource list with `Existing`, `Pending`, or `Placeholder` status

`PPT-MASTER-PROMPT.md` is the final handoff artifact the user can copy into `ppt-master`.

When referring to source material inside `ppt-master`, prefer repo-local paths such as:
- `ppt-master/skills/ppt-master/templates/layouts/`
- `ppt-master/skills/ppt-master/references/`
- `ppt-master/skills/ppt-master/workflows/`

## Long-Term Evolution Rules

1. Treat `.opencode/agents/` as the source of truth for stage responsibilities and handoff contracts.
2. Keep runtime outputs in `.ppt-workflow/` and avoid coupling repository source to one specific deck run.
3. Capture external-tool research as synthesized notes, not as a requirement to vendor entire third-party repositories.
4. Prefer small contract changes that improve determinism across handoff and review.
5. Keep `ppt-master` integration prompt-first unless there is a concrete need to automate tighter coupling later.
6. Keep reusable template creation outside the default deck pipeline unless the user explicitly asks for it.

## Suggested Next Enhancements

1. Add a reusable `PPT-MASTER-PROMPT.md` template generator script if manual prompt assembly becomes repetitive.
2. Expand the manual `ppt-template-designer` path only if repeated template-creation work reveals missing brief fields or validation steps.
3. Expand render-based verification to classify issues by `content`, `design-brief`, `asset`, or `ppt-master-output`.
