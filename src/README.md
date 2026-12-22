# Source tree

This directory contains CarsonBSD Forge-authored source code.

The first component is forge-info, a small read-only utility written in C. Future project components may be added here as separate directories with their own build instructions and tests.

OpenBSD's original source tree is not stored here. The optional CVS helper fetches it separately into vendor/openbsd/src, which is ignored by Git.

Keep project-owned code distinct from upstream OpenBSD code and preserve all upstream notices when working with patches.
