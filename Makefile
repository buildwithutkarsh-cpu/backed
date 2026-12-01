
# =================================
# Backed - File Organizer CLI
# Makefile
# =================================

APP_NAME := backed
VERSION := 1.0.0

SOURCE := backed.sh
INSTALL_DIR ?= $(HOME)/.local/bin
TARGET := $(INSTALL_DIR)/$(APP_NAME)

SCRIPTS := backed.sh install.sh uninstall.sh

.DEFAULT_GOAL := help

.PHONY: help install uninstall test lint run clean

# Display available commands
help:
	@echo ""
	@echo "  Backed v$(VERSION) - CLI File Organizer"
	@echo ""
	@echo "  Available Commands:"
	@echo ""
	@echo "  make install       Install Backed CLI"
	@echo "  make uninstall     Uninstall Backed CLI"
	@echo "  make test          Check Bash syntax"
	@echo "  make lint          Run ShellCheck"
	@echo "  make run           Run Backed locally"
	@echo "  make clean         Remove generated files"
	@echo "  make help          Display this help"
	@echo ""

# Install Backed
install:
	@mkdir -p "$(INSTALL_DIR)"
	@install -m 755 "$(SOURCE)" "$(TARGET)"
	@echo "Backed installed successfully!"
# Uninstall Backed
uninstall:
	@if [ -f "$(TARGET)" ]; then \
		rm -f "$(TARGET)"; \
		echo "Backed uninstalled successfully!"; \
	else \
		echo "Backed is not installed."; \
	fi

# Check Bash syntax
test:
	@echo "Running syntax checks..."
	@set -e; for script in $(SCRIPTS); do \
		if [ -f "$$script" ]; then \
			echo "Checking $$script..."; \
			bash -n "$$script"; \
		else \
			echo "Warning: $$script not found"; \
		fi; \
	done
	@echo "All available syntax checks passed!"

# Run ShellCheck
lint:
	@command -v shellcheck >/dev/null 2>&1 || \
		(echo "Error: Install ShellCheck first."; exit 1)
	@shellcheck $(SCRIPTS)

# Run Backed locally
run:
	@bash "$(SOURCE)"

# Clean generated output
clean:
	@if [ "$(CONFIRM)" != "1" ]; then \
		echo "This will delete the uploadable directory."; \
		echo "Run: make clean CONFIRM=1"; \
		exit 1; \
	fi
	@rm -rf uploadable
	@echo "Generated files removed."
