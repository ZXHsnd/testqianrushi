CC      ?= clang
CFLAGS  ?= -Wall -Wextra -O2
SRCDIR   = c
BINS     = $(SRCDIR)/studio $(SRCDIR)/test

all: $(BINS)

$(SRCDIR)/studio: $(SRCDIR)/studio.c
	$(CC) $(CFLAGS) -o $@ $<

$(SRCDIR)/test: $(SRCDIR)/test.c
	$(CC) $(CFLAGS) -o $@ $<

run: $(SRCDIR)/studio
	./$(SRCDIR)/studio

run-test: $(SRCDIR)/test
	./$(SRCDIR)/test

clean:
	rm -f $(BINS)

.PHONY: all run run-test clean
