# PPT Workflow Research

## Scope

Local references reviewed:
- `references/anthropic-skills`
- `references/minimax-skills`
- `references/polished-documents-skills`
- `references/nanobanana-ppt-skills`

Local workflow compared against:
- `.opencode/agents/ppt-orchestrator.md`
- `.opencode/agents/ppt-layout-designer.md`
- `.opencode/agents/ppt-visual-planner.md`
- `.opencode/agents/ppt-deck-builder.md`
- `.opencode/agents/ppt-visual-verifier.md`
- `.opencode/agents/ppt-quality-reviewer.md`

## What The External References Do Well

### Anthropic PPTX Skill

Key strengths:
- topic-informed palette selection rather than generic defaults
- explicit visual QA loop after generation
- render-to-image verification guidance
- strong anti-boring design bias and repeated warnings against generic bullet slides
- reusable `theme-factory` with curated themes and font pairings

Useful files:
- `anthropic-skills/skills/pptx/SKILL.md`
- `anthropic-skills/skills/theme-factory/SKILL.md`

### MiniMax PPTX Generator / Plugin

Key strengths:
- separates orchestration, design tokens, page types, and single-slide generation
- uses explicit style recipes: Sharp / Soft / Rounded / Pill
- uses a strict theme object contract to reduce drift during slide generation
- modular compile flow: one slide file per page plus a deterministic compile step
- emphasizes page-type classification and layout variety

Useful files:
- `minimax-skills/skills/pptx-generator/SKILL.md`
- `minimax-skills/plugins/pptx-plugin/skills/ppt-orchestra-skill/SKILL.md`
- `minimax-skills/plugins/pptx-plugin/skills/design-style-skill/SKILL.md`
- `minimax-skills/plugins/pptx-plugin/skills/color-font-skill/SKILL.md`
- `minimax-skills/plugins/pptx-plugin/skills/slide-making-skill/SKILL.md`

### Polished Documents

Key strengths:
- explicit brand catalog with recognizable visual personalities
- structured brand metadata: colors, typography, radius, spacing, personality
- good fit for enterprise and consulting-style preset themes

Useful files:
- `polished-documents-skills/.claude/skills/document-polisher/SKILL.md`
- `polished-documents-skills/.claude/skills/document-polisher/brands/mckinsey.md`
- `polished-documents-skills/.claude/skills/document-polisher/brands/stripe.md`

### NanoBanana PPT Skills

Key strengths:
- image-first slide generation for visually expressive decks
- supports AI-generated visuals and transition video pipeline
- already uses Gemini image generation and FFmpeg-based video composition
- strong fit for keynote-like storytelling, launch decks, and motion-heavy output

Useful files:
- `nanobanana-ppt-skills/README.md`
- `nanobanana-ppt-skills/SKILL.md`

## Gaps In The Local Workflow

### 1. Theme Selection Is Still Too Implicit

Current local flow has `ppt-layout-designer`, but it does not yet expose:
- a named theme catalog
- a theme preview / selection step
- a stable token contract carried into build

Impact:
- design quality depends too much on free-form judgment
- consistency can drift between stages

### 2. Design System Tokens Are Not Yet Formalized Enough

Current local `DESIGN-SPEC.md` is directionally good, but it lacks a strict token contract similar to MiniMax.

Missing pieces:
- named recipe set
- formal palette keys
- component-level radius / padding / spacing tokens
- badge / footer / section-divider conventions

### 3. Build Path Selection Is Better, But Build Contracts Are Still Loose

Current workflow now supports `officecli-pptx`, `officecli-pitch-deck`, and `morph-ppt`, but the build stage still lacks:
- a normalized theme object contract
- a slide-type contract that all builders must follow
- explicit component recipe mapping by slide type

### 4. Visual Verification Exists, But Style Compliance Could Be Stronger

Current local workflow now has render-based verification, but it still does not explicitly verify:
- whether the chosen theme was applied consistently
- whether layout recipe drift occurred slide to slide
- whether page-type expectations were satisfied

### 5. No Explicit Brand / Style Library For The User To Choose From

Polished Documents shows the value of a small but recognizable brand/style catalog.
Current local flow can recommend style directions, but it does not yet provide:
- a preset style menu
- consulting / editorial / product / tech presets
- a standard mapping from deck scenario to style family

### 6. No Motion-Heavy Alternate Output Path

Current local workflow supports Morph, but it does not yet offer a separate image/video-first path like NanoBanana for:
- launch videos
- looping cover animations
- slide-to-slide transition clips
- interactive playback deliverables

## Recommended Enhancements

### A. Add A Theme Registry Layer

Add a local theme registry consumed by `ppt-layout-designer` and `ppt-deck-builder`.

Minimum shape:
- theme id
- scenario tags
- palette tokens
- font pairing
- radius / spacing recipe
- recommended build path

Suggested starter themes:
- `consulting-sharp` inspired by McKinsey
- `tech-stripe` inspired by Stripe
- `executive-midnight` inspired by Anthropic Midnight Executive / Ocean-style palettes
- `product-rounded` inspired by MiniMax Rounded

### B. Add Explicit Style Recipes

Promote these from implicit guidance into enforced recipe names:
- `sharp`
- `soft`
- `rounded`
- `pill`

Each recipe should define:
- page margins
- block spacing
- card radius
- image radius
- badge style
- chart/table styling hints

This is the most direct improvement to local consistency.

### C. Add Slide-Type Contracts To The Build Stage

Normalize page types across the workflow:
- cover
- toc
- section-divider
- content
- summary

Then let `ppt-story-architect`, `ppt-layout-designer`, and `ppt-deck-builder` all speak the same slide-type vocabulary.

This would reduce ambiguity in build and verification.

### D. Strengthen Visual Verifier With Style Checks

Extend `ppt-visual-verifier` so it also checks:
- theme consistency
- recipe consistency
- page-type visual adequacy
- whether actual rendered slides match the intended style family

The MiniMax `vision-analysis` skill is a good model for image-review prompt structure.

### E. Add A Brand / Preset Selection Step

Before build readiness approval, let the user select from a compact preset list when they have not specified a style.

Suggested menu families:
- Consulting
- Executive Report
- Tech Product
- Product Launch
- Editorial
- Education / Friendly

This combines Anthropic theme-factory and Polished Documents strengths.

### F. Add An Optional NanoBanana-Style Visual Mode

Do not replace the current PPT-first workflow.
Instead, add an alternate output mode for when the user wants:
- image-first decks
- motion-heavy storytelling
- video exports
- stylized AI visuals

This should be a separate branch rather than the default path.

### G. Add A Deterministic Build Manifest

Borrow the MiniMax compile mentality even if the local build stays on OfficeCLI.

Create a build manifest that records:
- theme id
- recipe id
- slide types
- asset usage by slide
- chosen build engine
- verification status

This would make the workflow easier to debug and audit.

## Best Near-Term Changes

If implementing incrementally, highest-value order is:

1. add a local theme registry and style recipe library
2. standardize slide-type vocabulary across outline, design, and build
3. strengthen `ppt-visual-verifier` to validate style consistency, not just overlap/clipping
4. add a preset style-selection step before build approval
5. optionally add a NanoBanana-style image/video branch for presentation-film outputs

## Summary

The local workflow is already stronger than most external skills in orchestration quality.
The biggest remaining opportunity is not end-to-end automation, but stronger design-system formalization.

External references suggest this direction:
- Anthropic: theme curation + aggressive visual QA
- MiniMax: strict design tokens + page-type modularity + deterministic build contracts
- Polished Documents: recognizable brand presets
- NanoBanana: separate image/video-first branch for motion-heavy storytelling
