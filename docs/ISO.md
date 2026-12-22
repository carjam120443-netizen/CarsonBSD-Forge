# Building CarsonBSD Forge

The normal CI workflow builds and tests the original Forge utility inside an OpenBSD 8.0 virtual machine. It then creates a custom OpenBSD installation ISO.

## Automated ISO

Every push to `main`, pull request, or manual workflow run triggers the build.

The workflow:

1. Starts an OpenBSD 8.0 VM on an Ubuntu GitHub Actions runner.
2. Uses an NFS workspace mount to avoid copying the entire runner work directory into the VM.
3. Builds and runs the `forge-info` self-test.
4. Packages the utility into `site80.tgz`, an OpenBSD custom installation set.
5. Downloads the official OpenBSD 8.0 amd64 installer ISO and verifies its published SHA256 checksum.
6. Adds `site80.tgz` to the installer ISO while replaying its boot configuration.
7. Adds a small `rc.conf.local` configuration that enables OpenBSD's built-in `xenodm` graphical login manager.
8. Uploads the ISO, installation set, utility binary, and checksums as one workflow artifact.

The resulting ISO boots the upstream OpenBSD installer. During installation:

- Configure the detected network interface with automatic DHCP when using a normal home network or VirtualBox NAT. Do not assume every machine uses the same interface name; let the installer detect it.
- Keep the `xbase`, `xshare`, `xfont`, and `xserv` file sets selected. These are OpenBSD's X11 base-system sets; they are not separate packages.
- Select the custom `site80.tgz` set to install `/usr/local/bin/forge-info` and enable `xenodm` in `/etc/rc.conf.local`.

After installation and reboot, OpenBSD should present its graphical `xenodm` login screen and default X11 session (the stock OpenBSD desktop/window-manager experience, not a custom CarsonUI desktop yet). Networking is configured by the OpenBSD installer using the interface and DHCP choice you make there; the project deliberately does not hard-code an interface name that may be wrong on another computer. This is an OpenBSD-based installer with a CarsonBSD Forge customization set, not a replacement kernel or independently developed operating system.

## Download

Open the repository's **Actions** tab, select the latest successful **CarsonBSD Forge build and ISO** run, and download the `carsonbsd-forge-...` artifact.

The ISO is named `CarsonBSD-Forge-<version>-amd64.iso`. Verify it with the included `SHA256SUMS` file before using it.

## Important

The workflow currently targets OpenBSD 8.0 amd64. The site-set name `site80.tgz` must match that release. When changing the OpenBSD release, update the VM release, official ISO URL, checksum URL, and site-set name together.
