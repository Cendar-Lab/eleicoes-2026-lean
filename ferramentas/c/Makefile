.RECIPEPREFIX := >
CC      := gcc
CFLAGS  := -std=c11 -Wall -Wextra -Werror -Wpedantic -O2
SANFLAGS := -std=c11 -Wall -Wextra -Werror -Wpedantic -g -O1 -fsanitize=address,undefined -fno-omit-frame-pointer
BINDIR  := ../bin

.PHONY: all test clean

all: $(BINDIR)/el26_hash

$(BINDIR):
> mkdir -p $(BINDIR)

$(BINDIR)/el26_hash: el26_hash.c el26_sha256.c el26_sha256.h | $(BINDIR)
> $(CC) $(CFLAGS) -o $@ el26_hash.c el26_sha256.c

test: test_sha256.c el26_sha256.c el26_sha256.h | $(BINDIR)
> $(CC) $(SANFLAGS) -o $(BINDIR)/test_sha256 test_sha256.c el26_sha256.c
> $(BINDIR)/test_sha256

clean:
> rm -rf $(BINDIR)
