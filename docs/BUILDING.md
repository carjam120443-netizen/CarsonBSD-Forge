# Source and build workflow

CarsonBSD Forge does not currently contain a forked OpenBSD kernel or base system. The repository contains original project scaffolding and userland components. OpenBSD upstream source is fetched separately when needed.

## 1. Match the source to the installed system

OpenBSD recommends using binaries close to the source version being built. Do not attempt to upgrade from one release to another by compiling a source tree intended for a different release.

Read the official OpenBSD source-build FAQ and the release(8) manual before building upstream components:

- https://www.openbsd.org/faq/faq5.html
- https://man.openbsd.org/release.8

## 2. Fetch upstream source

Run this inside the OpenBSD VM, from a checkout of this repository:

    make fetch-src OPENBSD_CVS_TAG=OPENBSD_x_y

Replace the example tag with the correct tag for the installed release. The helper fetches only the upstream src module into vendor/openbsd/src. That directory is ignored by Git so the full upstream source tree is not accidentally committed here.

The helper refuses to overwrite an existing source checkout.

## 3. Build original Forge components

The first project-owned utility is forge-info.

    make build
    make check

This builds and runs the utility's self-test. It does not build or install the OpenBSD kernel or base system.

## 4. OpenBSD base-system builds

Building an OpenBSD kernel or base system is a separate, advanced task. Follow the official release documentation for the exact release and architecture. Keep the VM snapshot current and use a disposable test VM.

Do not run experimental kernel installation or base-system replacement commands on a host machine or a system containing important data.

## Current limitations

- No custom kernel is implemented.
- No custom bootloader or installer is implemented.
- No full operating-system image is produced by this repository yet.
- No automated OpenBSD base-system build is provided.
