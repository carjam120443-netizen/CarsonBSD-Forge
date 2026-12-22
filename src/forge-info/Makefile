PROG=	forge-info
SRCS=	forge-info.c
CFLAGS+=	-Wall -Wextra -Wpedantic -std=c99
PREFIX?=	/usr/local
BINDIR?=	$(PREFIX)/bin

.PHONY: all check clean install

all: $(PROG)

$(PROG): $(SRCS)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(SRCS)

check: $(PROG)
	./$(PROG) --self-test

install: $(PROG)
	install -d "$(DESTDIR)$(BINDIR)"
	install -m 755 $(PROG) "$(DESTDIR)$(BINDIR)/$(PROG)"

clean:
	rm -f $(PROG) *.o
