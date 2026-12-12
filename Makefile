SHELL := /bin/bash
REGISTRY ?= 13mns13
IMAGE ?= node-bun
BUN_VERSION ?= 1.4.5
PLATFORMS ?= linux/amd64
NODE_MAJOR ?= 26
FLAVOR ?= alpine

TARGET := node$(NODE_MAJOR)-$(FLAVOR)

ifeq ($(FLAVOR),alpine)
SMOKE_TAG := $(REGISTRY)/$(IMAGE):$(NODE_MAJOR)
else
SMOKE_TAG := $(REGISTRY)/$(IMAGE):$(NODE_MAJOR)-$(FLAVOR)
endif

.PHONY: help build build-all verify plan push shell hub

help: ## Show available targets
	@grep -hE '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) \
		| awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

build: ## Build one target, host platform only (NODE_MAJOR=26 FLAVOR=alpine|bookworm|full)
	docker buildx bake $(TARGET) \
		--set '*.platform=$(PLATFORMS)' \
		--set '*.output=type=docker'
	./scripts/smoke.sh $(SMOKE_TAG)

build-all: ## Build the whole matrix for the host platform
	docker buildx bake --set '*.platform=$(PLATFORMS)' --set '*.output=type=docker'

verify: ## Smoke-test every locally built primary tag
	@status=0; \
	for tag in 26 26-bookworm 26-full 24 24-bookworm 24-full 22 22-bookworm 22-full; do \
		if docker image inspect "$(REGISTRY)/$(IMAGE):$$tag" >/dev/null 2>&1; then \
			./scripts/smoke.sh "$(REGISTRY)/$(IMAGE):$$tag" || status=1; \
		else \
			echo "skip $(REGISTRY)/$(IMAGE):$$tag (not built)"; \
		fi; \
	done; \
	exit $$status

plan: ## Print every target with its tags
	@docker buildx bake --print \
		| python3 -c 'import json,sys; d=json.load(sys.stdin); [print(f"{t}:\n  " + "\n  ".join(x["tags"])) for t, x in sorted(d["target"].items())]'

push: ## Build the multi-arch matrix and push it
	docker buildx bake --push

shell: ## Open a shell in the last built image
	docker run --rm -it $(SMOKE_TAG) sh

hub: ## Sync the Docker Hub description from README.md
	./scripts/publish-hub.sh
