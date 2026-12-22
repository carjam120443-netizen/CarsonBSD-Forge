# Contributing to CarsonBSD Forge

CarsonBSD Forge is in its early experimental stage. The project is currently focused on establishing a reliable OpenBSD-based development environment and documenting its design.

## Before contributing

- Open an issue to discuss substantial ideas or proposed system changes.
- Keep changes focused and explain the problem they solve.
- Do not claim that a feature works unless it has been tested.
- Do not submit copied OpenBSD source without preserving its notices and following its license.
- Keep original CarsonBSD Forge code clearly separated from upstream code.

## Changes to system components

Changes that affect boot, networking, storage, authentication, system security, or the base system should include:

- A description of the intended behavior.
- The OpenBSD release and environment used for testing.
- Test steps and observed results.
- A recovery or rollback plan.
- Notes about upstream dependencies and licensing.

## Documentation

Update the relevant documentation when a change affects setup, architecture, development, or user-visible behavior.

## Licensing

CarsonBSD Forge does not currently declare one blanket license for the entire repository. OpenBSD and other third-party components retain their own licenses and notices. Licensing for original project code will be stated explicitly when decided.

Until a license is added to a particular original component, do not assume that it is available for unrestricted reuse.
