# forge-info

The first original CarsonBSD Forge userland utility.

forge-info prints basic information about the system on which it is running. It uses the standard uname system interface and does not modify the system.

## Build

From the repository root:

    make build

Or from this directory:

    make

## Run

    ./forge-info
    ./forge-info --version
    make check

The utility is a project component, not an operating-system kernel or a replacement for OpenBSD system tools.
