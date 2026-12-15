# plzsys: the PLZ/SYS compiler, source to Z code (the WEGA /usr/bin/plzsys 4.2)
CC = cc
CFLAGS = -std=c99 -pedantic -D_POSIX_C_SOURCE=200809L -O2 -g -Wall -Wextra
PROG = plzsys

SRCS = $(wildcard *.c)
OBJS = $(SRCS:.c=.o) plzio.o
HDRS = $(wildcard *.h) ../plzio/plzio.h

all: $(PROG)

$(PROG): $(OBJS)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJS)

%.o: %.c $(HDRS)
	$(CC) $(CFLAGS) -c -o $@ $<

plzio.o: ../plzio/plzio.c ../plzio/plzio.h
	$(CC) $(CFLAGS) -c -o $@ ../plzio/plzio.c

check: $(PROG)
	sh tests/check.sh ./$(PROG)

clean:
	rm -f $(PROG) *.o

.PHONY: all check clean
