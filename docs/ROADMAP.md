# CarsonBSD Forge Roadmap

CarsonBSD Forge is being developed in stages. The project will begin as a carefully documented OpenBSD-based system and only replace upstream components when a working Carson-developed alternative exists.

This roadmap is a direction, not a promise that every item will ship.

## Phase 0 — Project foundation

- [x] Create the CarsonBSD Forge repository.
- [x] Document the project's goals and initial architecture.
- [ ] Install a clean OpenBSD/amd64 virtual machine.
- [ ] Record the exact OpenBSD release and VM configuration used.
- [ ] Create a clean VirtualBox snapshot before customization.

## Phase 1 — Development environment

- [x] Establish initial repeatable development targets with the repository Makefile.
- [x] Keep project-authored files separate from upstream OpenBSD files.
- [ ] Document how to reproduce the development environment.
- [ ] Create a way to test changes before using them in a VM.

## Phase 2 — First Carson components

- [x] Choose a small, self-contained utility as the first project component: forge-info.
- [x] Create an initial source tree for Carson-developed software.
- [x] Add initial documentation and a self-test alongside forge-info.
- [ ] Track upstream dependencies and licenses.

## Phase 3 — System integration

- [ ] Add optional Carson-specific system configuration.
- [ ] Develop a recognizable CarsonBSD Forge identity.
- [ ] Test upgrades and recovery from a known-good VM snapshot.
- [ ] Keep a clear way to identify modified files and components.

## Phase 4 — Larger system components

- [ ] Research a custom installer.
- [ ] Prototype a custom desktop environment or desktop configuration.
- [ ] Evaluate which existing components could realistically be replaced.
- [ ] Define compatibility and security requirements before replacing base components.

## Phase 5 — Long-term independence

- [ ] Maintain a documented list of upstream components and replacements.
- [ ] Establish a reproducible release and image-building process.
- [ ] Review whether the project is ready to maintain more of its own operating-system stack.

## Development rule

**Do not replace a working upstream component just for the sake of replacing it.** A Carson-developed replacement should have a defined purpose, documentation, testing, and a recovery path before it becomes part of the default system.
