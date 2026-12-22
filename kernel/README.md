# Kernel development

CarsonBSD Forge currently uses the OpenBSD kernel without modifications.

The upstream kernel source belongs to the OpenBSD source tree, normally under /usr/src/sys. The optional checkout helper places upstream source under the ignored vendor/openbsd/src/sys path.

Do not put copied OpenBSD kernel files here. When a project-specific kernel change is justified:

1. Identify the exact upstream release/tag.
2. Read the relevant OpenBSD source and license notices.
3. Keep a small, reviewable patch under patches/kernel/.
4. Document the reason, affected architecture, and test plan.
5. Build and test only in a disposable VM with a known-good recovery snapshot.

The kernel directory is for CarsonBSD Forge documentation and future project-owned kernel work; it is not a kernel source tree today.
