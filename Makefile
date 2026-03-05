SHELL := /bin/bash
IMAGE ?= ghcr.io/billyronks/gitops-fleet-deploy:dev

.PHONY: help lint test build docker-build docker-push dev-up deploy smoke render-tier1 render-tier2 render-tier3

help:
	@echo "Targets: lint test build docker-build docker-push dev-up deploy smoke render-tier1 render-tier2 render-tier3"

lint:
	@if command -v kustomize >/dev/null 2>&1; then \
		kustomize build overlays/tier1 >/dev/null && \
		kustomize build overlays/tier2 >/dev/null && \
		kustomize build overlays/tier3 >/dev/null; \
	else \
		echo "kustomize not installed; skipping lint render checks"; \
	fi

test:
	bash tests/smoke.sh

build:
	@if command -v kustomize >/dev/null 2>&1; then \
		kustomize build overlays/tier1 > /tmp/tier1.yaml && \
		kustomize build overlays/tier2 > /tmp/tier2.yaml && \
		kustomize build overlays/tier3 > /tmp/tier3.yaml; \
	else \
		echo "kustomize not installed; skipping build render"; \
	fi

docker-build:
	docker build -t $(IMAGE) .

docker-push:
	docker push $(IMAGE)

dev-up:
	bash ../scripts/deploy-core.sh

deploy:
	bash ../scripts/deploy-core.sh

smoke:
	bash tests/smoke.sh

render-tier1:
	@if command -v kustomize >/dev/null 2>&1; then kustomize build overlays/tier1 > /tmp/tier1.yaml; else echo "kustomize not installed"; fi

render-tier2:
	@if command -v kustomize >/dev/null 2>&1; then kustomize build overlays/tier2 > /tmp/tier2.yaml; else echo "kustomize not installed"; fi

render-tier3:
	@if command -v kustomize >/dev/null 2>&1; then kustomize build overlays/tier3 > /tmp/tier3.yaml; else echo "kustomize not installed"; fi
