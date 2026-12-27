.DEFAULT_GOAL := check

PYTHON_IMAGE := python:$(shell cat .python-version)
MARKDOWN_IMAGE := node:26.15.1
SHELLCHECK_IMAGE := koalaman/shellcheck:v0.12.0

export PYTHON_IMAGE MARKDOWN_IMAGE SHELLCHECK_IMAGE
export CHECK_TIMEOUT_SECONDS CHECK_MEMORY CHECK_SCRATCH_SIZE CHECK_WORK_SIZE CHECK_TMP_SIZE

.PHONY: check lint build

check lint build:
	@./tests/container/check-stock $@
