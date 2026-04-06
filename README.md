# PPT Agent Workflow

This repository contains a local, multi-agent PPT production workflow designed to evolve over time.

It keeps three layers separate:
- workflow orchestration and agent contracts
- reusable local skills and helper scripts
- runtime artifacts and external references

## Repository Layout

### Core Workflow
- `.opencode/agents/`: specialist agent definitions for research, story, writing, layout, external asset planning, asset collection, build, visual verification, and optional non-visual review
- `.opencode/opencode.json`: agent model and runtime configuration
- `scripts/`: local workflow helper scripts such as PPT rendering
- `design/ppt-theme-registry.md`: local theme registry and style recipe library
- `rules/`: shared workflow rules loaded through `.opencode/opencode.json`

### Local Skills
- `.agents/skills/`: reusable skills used by the workflow, including `officecli-pptx`, `officecli-pitch-deck`, `officecli-data-dashboard`, `morph-ppt`, and related document skills

### Research Notes
- `references/PPT-WORKFLOW-RESEARCH.md`: synthesis of external reference workflows and local enhancement ideas

### Runtime Workspace
- `.ppt-workflow/`: working directory for a single deck run

This directory is intentionally treated as runtime state and is not committed by default. It may contain generated decks, downloaded assets, rendered slide images, and temporary planning artifacts.

## Workflow Shape

The default pipeline is:

1. `ppt-orchestrator`
2. `ppt-researcher`
3. `ppt-story-architect`
4. `ppt-slide-writer`
5. `ppt-layout-designer`
6. `ppt-visual-planner`
7. `ppt-asset-manager`
8. `ppt-deck-builder`
9. `ppt-visual-verifier`
10. `ppt-quality-reviewer` when optional non-visual QA is needed

## Design System Source Of Truth

The design system now relies on two explicit layers:
- `theme_id`: palette, typography, and high-level visual identity
- `style_recipe_id`: spacing, radius, density, and component token system

Keep these distinct from slide-level `layout recipes`, which define composition patterns per slide type.

## Long-Term Evolution Rules

1. Treat `.opencode/agents/` as the source of truth for stage responsibilities and handoff contracts.
2. Keep new style systems in `design/ppt-theme-registry.md` unless there is a strong reason to split them further.
3. Keep runtime outputs in `.ppt-workflow/` and avoid coupling repository source to one specific deck run.
4. Capture external-tool research as synthesized notes, not as a requirement to vendor entire third-party repositories.
5. Prefer small contract changes that improve determinism across design, build, and review.

## Suggested Next Enhancements

1. Standardize slide-type contracts across outline, design, build, and review.
2. Add a deterministic build manifest for deck-level traceability.
3. Expand render-based verification to enforce style consistency by slide type.
4. Add a compact preset selection step in the orchestrator when style is unspecified.
