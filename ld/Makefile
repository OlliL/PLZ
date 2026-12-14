# plzld: the loader of the PLZ tools (the WEGA /bin/ld: non-segmented Z8000 and 8-bit objects)
CC = cc
CFLAGS = -std=c99 -pedantic -D_POSIX_C_SOURCE=200809L -O2 -g -Wall -Wextra
PROG = plzld

SRCS = $(wildcard *.c)
OBJS = $(SRCS:.c=.o)
HDRS = $(wildcard *.h)

all: $(if $(SRCS),$(PROG))

$(PROG): $(OBJS)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJS)

%.o: %.c $(HDRS)
	$(CC) $(CFLAGS) -c -o $@ $<

check: $(PROG)
	sh tests/check.sh ./$(PROG)

clean:
	rm -f $(PROG) *.o

.PHONY: all check clean
