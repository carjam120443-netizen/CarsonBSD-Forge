# Developer tools

This directory is reserved for project-maintenance helpers that are not part of the installed operating system.

Scripts should:

- Explain what they do before performing significant actions.
- Avoid changing host settings.
- Prefer read-only inspection by default.
- Require explicit arguments for operations that modify files.
- Work from the repository root or determine their own location.
- Be documented and tested on the intended OpenBSD VM.

The initial source checkout helper lives in scripts/fetch-openbsd-src.sh.
