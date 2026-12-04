CC = cc
CFLAGS = -std=c99 -D_POSIX_C_SOURCE -Ibytearray
SRC = main.c bytearray/bytearray.c
BUILDDIR = build

all: $(BUILDDIR)/file2array

$(BUILDDIR)/file2array: $(BUILDDIR) $(SRC)
	$(CC) $(CFLAGS) -o $@ $(SRC)

$(BUILDDIR):
	mkdir -p $(BUILDDIR)

clean:
	rm -rf $(BUILDDIR)

.PHONY: all clean
