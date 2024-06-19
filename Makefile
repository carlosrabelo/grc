MAKEFLAGS += --no-print-directory

.DEFAULT_GOAL := help

.PHONY: build build-linux clean deb fmt help install install-system lint quality test uninstall uninstall-system

BINARY_NAME := grc

export BINARY_NAME

help: ## Show available targets
	@echo "grc - Available targets"
	@echo ""
	@grep -hE '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) \
		| sort \
		| awk 'BEGIN {FS = ":.*## "} {printf "  %-15s %s\n", $$1, $$2}'

build: ## Debug build into target/debug/
	@./.make/build.sh

build-linux: ## Release build for Linux into target/release/
	@./.make/build-linux.sh

test: ## Run tests
	@./.make/test.sh

lint: ## Run linter
	@go vet ./...

fmt: ## Format code
	@go fmt ./...

quality: ## Run all quality checks
	@./.make/quality.sh

clean: ## Remove build artifacts
	@./.make/clean.sh

install: ## Install to ~/.local/bin (requires prior make build-linux)
	@./.make/install.sh

uninstall: ## Remove from ~/.local/bin (sudo only if needed)
	@./.make/uninstall.sh

deb: ## Build a .deb into dist/ (requires prior make build-linux)
	@./.make/deb.sh

install-system: ## Install to /usr/local/bin (requires prior make build-linux)
	@./.make/install-system.sh

uninstall-system: ## Remove from /usr/local/bin
	@./.make/uninstall-system.sh
