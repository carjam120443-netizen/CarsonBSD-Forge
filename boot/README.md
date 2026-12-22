# Boot process

CarsonBSD Forge currently relies on the standard OpenBSD boot process and bootloader. This directory is reserved for project documentation and future boot-related work.

No custom bootloader, kernel loader, or boot manager is implemented here.

Before changing boot behavior:

1. Record the exact OpenBSD release and VM firmware mode.
2. Keep a known-good VirtualBox snapshot.
3. Test changes in a disposable VM.
4. Preserve a reliable way to boot the original OpenBSD kernel.
5. Document recovery steps before experimenting.

Do not place copied upstream bootloader or kernel files here. Track any necessary source changes as small patches with upstream version and license information.
