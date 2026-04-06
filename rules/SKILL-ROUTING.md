# Skill Routing

Load the matching local skill before acting when a task depends on concrete tool behavior, file parsing, or Office automation.

Use these mappings:
- `.pptx` creation, editing, inspection, or extraction: `officecli-pptx`
- investor, sales, product-launch, or proposal decks: `officecli-pitch-deck`
- Morph-based decks or transition-heavy output: `morph-ppt`
- generic Office operations around the PPT workflow: `officecli`
- `.xlsx` or `.csv` inspection and analysis: `officecli-xlsx`
- `.xlsx` or `.csv` inputs that should become KPI/dashboard workbooks: `officecli-data-dashboard`
- `.docx` reading or editing: `officecli-docx`
- PDF extraction or manipulation: `pdf`
- if the right skill is unclear but likely exists: `find-skills`

Rules:
- do not invent CLI commands, parsing steps, or file-manipulation behavior when a matching skill exists
- if a skill covers the operation, its instructions override guesswork
- if the correct skill is unclear, resolve that first instead of improvising
