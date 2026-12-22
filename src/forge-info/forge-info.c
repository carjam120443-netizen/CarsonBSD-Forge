/*
 * forge-info - identify the CarsonBSD Forge development environment.
 *
 * This is an original, read-only userland utility. It does not change
 * system configuration or claim that the host is a standalone OS.
 */

#include <stdio.h>
#include <string.h>
#include <sys/utsname.h>

#define FORGE_VERSION "0.1.0"

static int
print_info(void)
{
	struct utsname info;

	puts("CarsonBSD Forge");
	printf("Forge utility version: %s\n", FORGE_VERSION);

	if (uname(&info) == 0) {
		printf("System: %s\n", info.sysname);
		printf("Release: %s\n", info.release);
		printf("Machine: %s\n", info.machine);
	} else {
		perror("uname");
		return 1;
	}

	puts("Status: OpenBSD-based development project");
	return 0;
}

int
main(int argc, char **argv)
{
	if (argc == 2 && strcmp(argv[1], "--self-test") == 0) {
		struct utsname info;

		if (uname(&info) != 0) {
			perror("uname");
			return 1;
		}
		puts("forge-info self-test: PASS");
		return 0;
	}

	if (argc == 2 && strcmp(argv[1], "--version") == 0) {
		printf("forge-info %s\n", FORGE_VERSION);
		return 0;
	}

	if (argc > 1) {
		fprintf(stderr, "Usage: %s [--version|--self-test]\n", argv[0]);
		return 2;
	}

	return print_info();
}
