MAKEFLAGS += --no-print-directory

.DEFAULT_GOAL := help

.PHONY: build clean help jar quality run

APP_NAME := mars
JAR_FILE := $(APP_NAME).jar
BUILD_DIR := build
ENCODING := iso-8859-1

JAVA_FILES := $(shell find . -name '*.java')

help: ## Show available targets
	@echo "$(APP_NAME) - Available targets"
	@echo ""
	@grep -hE '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) \
		| sort \
		| awk 'BEGIN {FS = ":.*## "} {printf "  %-15s %s\n", $$1, $$2}'

build: ## Compile all Java sources and copy resources
	@mkdir -p $(BUILD_DIR)
	@javac -encoding $(ENCODING) -Xlint:-dep-ann -d $(BUILD_DIR) -sourcepath . $(JAVA_FILES)
	@cp Config.properties Syscall.properties Settings.properties PseudoOps.txt *.xml "$(BUILD_DIR)/" 2>/dev/null || true
	@cp -r help images "$(BUILD_DIR)/" 2>/dev/null || true
	@echo "Build complete."

jar: build ## Package into executable JAR
	@./.make/jar.sh "$(JAR_FILE)" "$(BUILD_DIR)"

run: jar ## Launch MARS GUI
	@./.make/run.sh "$(JAR_FILE)"

cli: jar ## Run MARS in CLI mode (usage: make cli ARGS="program.asm")
	@./.make/cli.sh "$(JAR_FILE)" "$(ARGS)"

quality: build ## Check for compilation errors
	@echo "All sources compile successfully."

clean: ## Remove build artifacts
	@./.make/clean.sh "$(BUILD_DIR)" "$(JAR_FILE)"
