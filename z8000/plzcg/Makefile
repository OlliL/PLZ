# plzcgz8000: the code generator of PLZ/SYS for the Z8000, Z code to a Zilog object (the WEGA /usr/bin/plzcg 2.3)
CC = cc
CFLAGS = -std=c99 -pedantic -D_POSIX_C_SOURCE=200809L -O2 -g -Wall -Wextra
PROG = plzcgz8000

SRCS = $(wildcard *.c)
OBJS = $(SRCS:.c=.o) plzio.o
HDRS = $(wildcard *.h) ../../plzio/plzio.h

all: $(PROG)

$(PROG): $(OBJS)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJS)

%.o: %.c $(HDRS)
	$(CC) $(CFLAGS) -c -o $@ $<

plzio.o: ../../plzio/plzio.c ../../plzio/plzio.h
	$(CC) $(CFLAGS) -c -o $@ ../../plzio/plzio.c

check: $(PROG)
	sh tests/check.sh ./$(PROG)

clean:
	rm -f $(PROG) *.o

.PHONY: all check clean
