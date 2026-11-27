# godot-xbox-devmode — Basic Makefile

GODOT_VERSION  ?= 4.6
BUILD_DIR      ?= build
DIST_DIR       ?= dist
CERT_DIR       ?= certs

XBOX_IP        ?= 192.168.1.100
DEVPORTAL_PORT ?= 11443

.DEFAULT_GOAL := help
.PHONY: help toolchain templates host-tools cert deploy-appx clean

help: ## Show available targets
	@echo "godot-xbox-devmode (Godot $(GODOT_VERSION))"
	@echo ""
	@echo "Usage: make <target> [XBOX_IP=x.x.x.x]"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-14s %s\n", $$1, $$2}'

toolchain: ## Set up Windows UWP cross-compile / SDK build environment
	@echo "[TODO] Set up UWP x64 build toolchain (MSVC / clang-cl + Windows SDK)"

templates: ## Build Godot UWP x64 debug/release export templates (.tpz)
	@echo "[TODO] Build Godot $(GODOT_VERSION) UWP x64 templates into $(DIST_DIR)/"

host-tools: ## Fetch/build cross-platform Appx/MSIX packager and signing tools
	@echo "[TODO] Prepare Appx/MSIX packaging and signing tools for macOS/Linux/Windows"

cert: ## Generate self-signed development certificate (.pfx / .cer) for Dev Mode
	@echo "[TODO] Generate self-signed UWP certificate into $(CERT_DIR)/"

deploy-appx: ## Upload signed .appx/.msix to Xbox Device Portal
	@echo "[TODO] Upload package to https://$(XBOX_IP):$(DEVPORTAL_PORT)"

clean: ## Remove build and distribution artifacts
	rm -rf "$(BUILD_DIR)" "$(DIST_DIR)"
