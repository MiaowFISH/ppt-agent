# Manual Template Design Workflow

This is the canonical workflow for creating a new reusable `ppt-master` template.

## Purpose

Use this workflow only when the user explicitly wants a new reusable template for future decks.

## Stages

1. user manually invokes `ppt-template-designer`
2. `ppt-template-designer` writes `.ppt-workflow/TEMPLATE-BRIEF.md`
3. `ppt-template-designer` writes `.ppt-workflow/TEMPLATE-MASTER-PROMPT.md`
4. user runs the prompt in `ppt-master`

## Canonical Runtime Artifacts

- `.ppt-workflow/TEMPLATE-BRIEF.md`
- `.ppt-workflow/TEMPLATE-MASTER-PROMPT.md`

## Rules

- do not insert this workflow into the normal deck orchestration path
- prefer an existing template or `free_design` unless the user clearly wants a reusable template asset
- template creation output should target the `ppt-master` library contract, not a one-off deck-only customization
