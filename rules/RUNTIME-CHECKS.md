# Runtime Checks

Before routing or executing a stage that depends on external tooling, verify the minimum runtime for that stage.

Asset work:
- verify `curl` and `gallery-dl`
- verify `python3`
- verify `uv` when Python bootstrap may be needed
- use environment variables for credentials such as `PEXELS_API_KEY`
- when `PEXELS_API_KEY` is present, prefer `Pexels API` over generic web search for stock-photo discovery
- prefer workflow-local runtimes under `.ppt-workflow/runtime/...`
- install only the minimal missing dependencies
- use a workflow-local Python environment for image preprocessing when `Pillow` is missing
- after any asset download, verify the file exists and has a non-trivial size before treating the download as successful
- after any image preprocessing step, verify the output file exists and remains non-trivial in size

Render-based review:
- verify `soffice` and `pdftoppm`
- prefer `scripts/render-ppt-slides.sh` for PPT-to-image rendering

General rules:
- prefer existing shell tools over ad hoc scripts when they are sufficient
- do not assume global Python modules are installed
- if a required command or environment variable is missing, report the blocker by name
