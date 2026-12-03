BEND ?= bend

.PHONY: check test build clean

# Type-check every module and run the checked examples.
check:
	$(BEND) cli/main.bend --check-only
	$(BEND) tests/examples.bend --check-only

# dist/opensigns      native command line
# dist/opensigns.mjs  ES module of the pure defs, for JavaScript
build:
	mkdir -p dist
	$(BEND) cli/main.bend -o dist/opensigns
	$(BEND) opensigns.bend -o dist/opensigns.mjs

test: check build
	node --test tests/js.test.mjs

clean:
	rm -rf dist
