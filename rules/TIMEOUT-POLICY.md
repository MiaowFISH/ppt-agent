# Timeout Policy

`officecli`-based PPT builds can take significantly longer than ordinary shell tasks.

Rules:
- use a timeout of at least `300000ms` for `officecli-pptx`, `officecli-pitch-deck`, `morph-ppt`, or closely related build commands
- do not classify a build as failed just because a shorter default timeout would have interrupted it
- prefer one reproducible build command or build script over fragmented manual steps

If repeated timeout pressure or environment instability persists:
- stop retrying blindly
- emit a reproducible build script
- provide the exact manual command to run
- state the expected output `.pptx` path
- summarize why manual execution is preferred in that case
