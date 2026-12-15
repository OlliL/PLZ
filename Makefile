# PLZ: every tool of every processor
DIRS = z8000/plzasm sys z8000/plzcg ld

all check clean:
	for d in $(DIRS); do $(MAKE) -C $$d $@ || exit 1; done

.PHONY: all check clean
