# Source tree layout

    CarsonBSD-Forge/
    |-- config/                 Example Forge configuration
    |-- docs/                   Project and build documentation
    |-- etc/                    Example system configuration snippets
    |-- kernel/                 Kernel development notes
    |-- patches/                Future reviewable upstream patches
    |-- scripts/                Development helper scripts
    |-- src/
    |   |-- forge-info/         First original userland utility
    |-- tools/                  Developer tooling notes
    |-- vendor/openbsd/         Ignored upstream source checkout
    |-- Makefile                Top-level development targets
    |-- README.md

The vendor/openbsd directory is intentionally not committed. OpenBSD source is maintained upstream and has its own source-management workflow and license notices.

Only project-authored code and documentation belong in the tracked CarsonBSD Forge source tree unless a specific upstream-derived file is intentionally included with its required notices and licensing.
