# CarsonBSD Forge Architecture

## Current design

CarsonBSD Forge starts from a complete OpenBSD installation. It is not a new kernel or an independent operating system yet.

The initial strategy is to keep the upstream foundation intact while building Carson-developed software around it. Over time, individual components may be replaced when suitable alternatives are ready.

## Initial component map

| Layer | Initial implementation | Future direction |
|---|---|---|
| Kernel | OpenBSD kernel | Evaluate custom changes only when justified |
| Base userland | OpenBSD base system | Add Carson utilities; consider replacements individually |
| C library and core interfaces | OpenBSD-provided components | Preserve compatibility unless a deliberate redesign is undertaken |
| Package management | OpenBSD packages and tools | Research a Carson package workflow later |
| Shell | OpenBSD default shell | Optional Carson command-line tools and shell experience |
| System configuration | OpenBSD defaults | Version-controlled CarsonBSD Forge configuration |
| Desktop | OpenBSD-supported graphical stack | Custom desktop experience is a long-term goal |
| Installer | OpenBSD installer | Research a custom installer after the base system is understood |

## Separation of upstream and project code

Project-authored code should live in clearly named CarsonBSD Forge directories. Avoid silently modifying upstream source files.

When an upstream file must be changed:

1. Record the original file and the reason for the change.
2. Keep the patch or modification easy to review.
3. Record the upstream version the change applies to.
4. Document how to revert the change.
5. Check the relevant upstream license and copyright notices.

## Design principles

- **Incremental development:** build and test small pieces.
- **Recoverability:** keep clean VM snapshots and known-good boot states.
- **Traceability:** make it clear which parts come from OpenBSD and which are original.
- **Security:** do not disable upstream security features without a documented reason.
- **Compatibility:** understand the interfaces a component provides before replacing it.
- **Documentation:** update the relevant documentation when behavior changes.

## Important distinction

An OpenBSD-based derivative is not automatically an independent Unix-like operating system. CarsonBSD Forge will only become more independent as it develops and maintains its own components, interfaces, build process, and system integration.
