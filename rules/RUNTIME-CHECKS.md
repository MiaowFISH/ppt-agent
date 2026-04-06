# Runtime Checks

Before routing or executing a stage that depends on external tooling, verify the minimum runtime for that stage.

Asset work:
- verify `curl` and `gallery-dl`
- verify `uv` when Python bootstrap may be needed
- use environment variables for credentials such as `PEXELS_API_KEY`
- prefer workflow-local runtimes under `.ppt-workflow/runtime/...`
- install only the minimal missing dependencies

Render-based review:
- verify `soffice` and `pdftoppm`
- prefer `scripts/render-ppt-slides.sh` for PPT-to-image rendering

General rules:
- prefer existing shell tools over ad hoc scripts when they are sufficient
- do not assume global Python modules are installed
- if a required command or environment variable is missing, report the blocker by name
