.NOTPARALLEL:
.PHONY: help lint typecheck test build verify

help:
	@echo "Run make lint, typecheck, test or build. Use make verify for all four."

lint:
	@echo "[lint] No project linter configured yet — replace this target in Makefile"

typecheck:
	@echo "[typecheck] No project type checker configured yet — replace this target in Makefile"

test:
	@echo "[test] No project test suite configured yet — replace this target in Makefile"

build:
	@echo "[build] No project build command configured yet — replace this target in Makefile"

verify: lint typecheck test build
	@echo "[verify] All configured tasks completed. See above for any missing checks."
