SHELL := /usr/bin/env bash

.PHONY: build verify test clean

TARGET ?= both

build:
	bash ./scripts/build.sh "$(TARGET)"

verify:
	bash ./scripts/verify.sh "$(TARGET)"

test:
	bash ./tests/check-font-embedding.sh

clean:
	bash ./scripts/clean.sh
