# CarsonBSD Forge top-level development targets.
# This does not build or replace the OpenBSD kernel or base system.

.PHONY: all help build check clean fetch-src

all: build

help:
	@echo "CarsonBSD Forge development targets:"
	@echo "  make build       Build original Forge userland components"
	@echo "  make check       Run component checks"
	@echo "  make clean       Remove generated component binaries"
	@echo "  make fetch-src   Fetch OpenBSD src (requires OPENBSD_CVS_TAG)"
	@echo ""
	@echo "Example:"
	@echo "  make fetch-src OPENBSD_CVS_TAG=OPENBSD_x_y"

build:
	$(MAKE) -C src/forge-info

check:
	$(MAKE) -C src/forge-info check

clean:
	$(MAKE) -C src/forge-info clean

fetch-src:
	@test -n "$(OPENBSD_CVS_TAG)" || (echo "Set OPENBSD_CVS_TAG to the tag matching your installed OpenBSD release."; exit 1)
	OPENBSD_CVS_TAG="$(OPENBSD_CVS_TAG)" sh ./scripts/fetch-openbsd-src.sh
