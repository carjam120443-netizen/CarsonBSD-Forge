# VirtualBox Development VM

This guide describes the initial virtual machine for CarsonBSD Forge development. It is intended for an isolated lab environment, not a production deployment.

## Recommended VM configuration

| Setting | Value |
|---|---|
| Name | CarsonBSD Forge |
| Type | BSD |
| Version | OpenBSD (64-bit) |
| Memory | 4096 MB |
| Processors | 2 |
| Virtual disk | 40 GB, dynamically allocated VDI |
| Firmware | BIOS for the first installation |
| Network | NAT |
| Graphics | Leave 3D acceleration disabled initially |

These are starting values. They can be adjusted if the guest needs more resources.

## Create the VM

1. Open VirtualBox and create a new virtual machine named **CarsonBSD Forge**.
2. Select **BSD** as the type and **OpenBSD (64-bit)** as the version.
3. Assign 4096 MB of memory and 2 virtual CPUs.
4. Create a new 40 GB dynamically allocated virtual disk.
5. In **Settings → System → Motherboard**, leave EFI disabled for the first install.
6. In **Settings → Storage**, attach the OpenBSD installer ISO to the optical drive. Keep the virtual hard disk attached to a SATA controller.
7. In **Settings → Network**, use **NAT** for the first installation.
8. Start the VM and boot from the installer ISO.

If VirtualBox does not offer the OpenBSD 64-bit guest type, check that hardware virtualization is enabled in the host firmware and that VirtualBox can access it.

## Obtain installation media

Use the official OpenBSD download page:

- https://www.openbsd.org/amd64.html
- Installation instructions: https://www.openbsd.org/faq/faq4.html

Choose the amd64 installer ISO for the current release. The full installer image is named installXX.iso, where XX is the release number. The official release page identifies the matching image and release files.

Verify downloaded installation media using the checksum and signature files supplied by the OpenBSD mirror. Do not rely on an ISO from an unofficial download site.

## Installation notes

1. Boot the ISO and choose **Install**.
2. Follow the OpenBSD installer prompts.
3. For a basic VM, the default disk layout and file-set choices are a reasonable starting point.
4. Set a hostname such as carsonbsd-forge.
5. Configure the network using the detected virtual network interface and DHCP.
6. Remove the installer ISO from the virtual optical drive after installation, then reboot.

The exact prompts and file-set names can vary by OpenBSD release. Follow the official installation guide for the release being installed.

## Snapshot workflow

Create snapshots at important checkpoints:

- 01-clean-install — first successful boot after installation.
- 02-updated-base — after applying the normal OpenBSD updates.
- 03-forge-dev-ready — after the development environment is configured.

Before changing system files or experimenting with low-level components, shut down the VM and create a snapshot. Keep important project source code in Git; snapshots are not a substitute for version control.

## Safety boundaries

- Do not attach or pass through your host's real system disk.
- Do not experiment on the host operating system.
- Keep the VM's project files backed up in the repository.
- Treat snapshots as disposable recovery points, not permanent backups.
