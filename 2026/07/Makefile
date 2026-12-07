TARGET = main.rb
TEST_TARGETS = $(wildcard *_test.rb)

RUSTC ?= rustc
RUST_EDITION ?= 2021
RUSTFLAGS ?= -O -C overflow-checks=yes
RUST_SOURCES = $(wildcard *.rs)
RUST_BUILD_DIR = ../../bin/$(shell basename "$(abspath ..)")/$(shell basename "$(CURDIR)")
RUST_BINARY = $(RUST_BUILD_DIR)/main
RUST_TEST_BINARY = $(RUST_BUILD_DIR)/tests

.PHONY: rust rust0 rust-build rust-test rust-project

run:
	@if [ -z "$(wildcard *.txt)" ]; then \
		echo ":: No .txt files found in the directory"; \
	else \
		for file in *.txt; do \
			echo ":: Running on file: $$file"; \
			ruby $(TARGET) "$$file"; \
		done \
	fi

run0:
	@if [ -z "$(wildcard 0*.txt)" ]; then \
		echo ":: No .txt files found in the directory"; \
	else \
		for file in 0*.txt; do \
			echo ":: Running on file: $$file"; \
			ruby $(TARGET) "$$file"; \
		done \
	fi


test:
	@if [ -z "$(TEST_TARGETS)" ]; then \
		echo "No *_test.rb files found in the directory"; \
	else \
		for test_file in $(TEST_TARGETS); do \
			echo "Running test: $$test_file"; \
			ruby $$test_file; \
		done \
	fi

rust: RUST_INPUT_PATTERN = *.txt
rust0: RUST_INPUT_PATTERN = 0*.txt
rust rust0: rust-project $(RUST_BINARY)
	@if [ -z "$(wildcard $(RUST_INPUT_PATTERN))" ]; then \
		echo ":: No $(RUST_INPUT_PATTERN) files found in the directory"; \
	else \
		for file in $(RUST_INPUT_PATTERN); do \
			echo ":: Running on file: $$file"; \
			"$(RUST_BINARY)" "$$file" || exit $$?; \
		done \
	fi

rust-build: rust-project $(RUST_BINARY)

$(RUST_BINARY): $(RUST_SOURCES) Makefile
	@mkdir -p "$(RUST_BUILD_DIR)"
	$(RUSTC) --edition=$(RUST_EDITION) $(RUSTFLAGS) main.rs -o "$@"

rust-test: rust-project $(RUST_TEST_BINARY)
	"$(RUST_TEST_BINARY)"

$(RUST_TEST_BINARY): $(RUST_SOURCES) Makefile
	@mkdir -p "$(RUST_BUILD_DIR)"
	$(RUSTC) --edition=$(RUST_EDITION) --test main.rs -o "$@"

rust-project:
	@RUSTC="$(RUSTC)" RUST_EDITION="$(RUST_EDITION)" ruby ../../scripts/rust-project.rb
