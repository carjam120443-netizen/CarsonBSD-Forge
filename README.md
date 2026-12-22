# CarsonBSD Forge

**An experimental OpenBSD-based operating system project.**

CarsonBSD Forge starts with the OpenBSD foundation and gradually introduces custom Carson-developed components, utilities, system configurations, and desktop experiences. The long-term goal is to evolve from a customized OpenBSD-based system into a more independent Unix-like operating system.

> **Status:** Experimental — early development. Not intended for production use.

## Project goals

- Start from a working OpenBSD foundation.
- Develop original CarsonBSD Forge utilities and system components.
- Keep upstream and project-authored code clearly separated.
- Build a custom system configuration and installation experience.
- Explore a distinct desktop environment.
- Replace upstream components only when a tested alternative is ready.
- Preserve security, stability, and recoverability throughout development.

## Initial architecture

| Component | Initial foundation |
|---|---|
| Kernel | OpenBSD |
| Base system | OpenBSD |
| Package management | OpenBSD packages |
| Shell | OpenBSD default shell, with optional Carson tools |
| System configuration | OpenBSD defaults, progressively customized |
| Desktop | OpenBSD-supported graphical stack; custom experience planned |
| Installer | OpenBSD installer initially; custom installer is a future goal |

See [the architecture document](docs/ARCHITECTURE.md) for more detail.\n\n## Source tree and development\n\nThe repository now includes a top-level Makefile, a source-checkout helper, example configuration, kernel/patch notes, and the first original userland utility, forge-info. See [the source layout](docs/SOURCE-LAYOUT.md) and [build workflow](docs/BUILDING.md).\n\nInside the OpenBSD VM, build and test the original component with:\n\n    make build\n    make check\n\nOpenBSD base sources are fetched separately with CVS when needed. They are not copied into this repository; the helper stores them in the ignored vendor/openbsd/ directory. Read the [OpenBSD source-build FAQ](https://www.openbsd.org/faq/faq5.html) and [AnonCVS instructions](https://www.openbsd.org/anoncvs.html) first.

## Getting started

The first development target is an isolated OpenBSD/amd64 virtual machine.

- [VirtualBox setup guide](docs/VIRTUALBOX.md)
- [Development roadmap](docs/ROADMAP.md)
- [Contribution guidelines](CONTRIBUTING.md)

Use the official [OpenBSD/amd64 download page](https://www.openbsd.org/amd64.html) and [installation guide](https://www.openbsd.org/faq/faq4.html) to obtain and install OpenBSD. Verify installation media using the checksums and signatures provided by the official mirrors.

## Development philosophy

CarsonBSD Forge is built incrementally. The project will first learn, configure, and extend the OpenBSD foundation before attempting larger replacements. A component should not be replaced merely for branding; a replacement needs a clear purpose, documentation, testing, and a recovery path.

## Relationship to CarsonBSD

CarsonBSD Forge is a separate project from the existing CarsonBSD repository.

## Licensing

OpenBSD and other third-party components retain their respective upstream licenses and copyright notices. This repository does not currently declare one blanket license for all original project content. Licensing for original components will be stated explicitly when decided.

Do not assume that upstream code or unlicensed original project files are available for unrestricted reuse.

---

*CarsonBSD Forge — Building something different, one component at a time.*
