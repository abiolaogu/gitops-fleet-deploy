SHELL := /bin/bash
IMAGE ?= ghcr.io/billyronks/gitops-fleet-deploy:dev

.PHONY: help lint test build docker-build docker-push dev-up deploy smoke render-tier1 render-tier2 render-tier3

help:
	@echo "Targets: lint test build docker-build docker-push dev-up deploy smoke render-tier1 render-tier2 render-tier3"

lint:
	@KUSTOMIZE_CMD=""; \
	if command -v kustomize >/dev/null 2>&1; then \
		KUSTOMIZE_CMD="kustomize build --load-restrictor LoadRestrictionsNone"; \
	elif command -v kubectl >/dev/null 2>&1; then \
		KUSTOMIZE_CMD="kubectl kustomize --load-restrictor LoadRestrictionsNone"; \
	fi; \
	if [ -n "$$KUSTOMIZE_CMD" ]; then \
		$$KUSTOMIZE_CMD overlays/tier1 >/dev/null && \
		$$KUSTOMIZE_CMD overlays/tier2 >/dev/null && \
		$$KUSTOMIZE_CMD overlays/tier3 >/dev/null; \
	else \
		echo "kustomize/kubectl not installed; skipping lint render checks"; \
	fi

test:
	bash tests/smoke.sh

build:
	@KUSTOMIZE_CMD=""; \
	if command -v kustomize >/dev/null 2>&1; then \
		KUSTOMIZE_CMD="kustomize build --load-restrictor LoadRestrictionsNone"; \
	elif command -v kubectl >/dev/null 2>&1; then \
		KUSTOMIZE_CMD="kubectl kustomize --load-restrictor LoadRestrictionsNone"; \
	fi; \
	if [ -n "$$KUSTOMIZE_CMD" ]; then \
		$$KUSTOMIZE_CMD overlays/tier1 > /tmp/tier1.yaml && \
		$$KUSTOMIZE_CMD overlays/tier2 > /tmp/tier2.yaml && \
		$$KUSTOMIZE_CMD overlays/tier3 > /tmp/tier3.yaml; \
	else \
		echo "kustomize/kubectl not installed; skipping build render"; \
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
	@KUSTOMIZE_CMD=""; \
	if command -v kustomize >/dev/null 2>&1; then KUSTOMIZE_CMD="kustomize build --load-restrictor LoadRestrictionsNone"; \
	elif command -v kubectl >/dev/null 2>&1; then KUSTOMIZE_CMD="kubectl kustomize --load-restrictor LoadRestrictionsNone"; fi; \
	if [ -n "$$KUSTOMIZE_CMD" ]; then $$KUSTOMIZE_CMD overlays/tier1 > /tmp/tier1.yaml; else echo "kustomize/kubectl not installed"; fi

render-tier2:
	@KUSTOMIZE_CMD=""; \
	if command -v kustomize >/dev/null 2>&1; then KUSTOMIZE_CMD="kustomize build --load-restrictor LoadRestrictionsNone"; \
	elif command -v kubectl >/dev/null 2>&1; then KUSTOMIZE_CMD="kubectl kustomize --load-restrictor LoadRestrictionsNone"; fi; \
	if [ -n "$$KUSTOMIZE_CMD" ]; then $$KUSTOMIZE_CMD overlays/tier2 > /tmp/tier2.yaml; else echo "kustomize/kubectl not installed"; fi

render-tier3:
	@KUSTOMIZE_CMD=""; \
	if command -v kustomize >/dev/null 2>&1; then KUSTOMIZE_CMD="kustomize build --load-restrictor LoadRestrictionsNone"; \
	elif command -v kubectl >/dev/null 2>&1; then KUSTOMIZE_CMD="kubectl kustomize --load-restrictor LoadRestrictionsNone"; fi; \
	if [ -n "$$KUSTOMIZE_CMD" ]; then $$KUSTOMIZE_CMD overlays/tier3 > /tmp/tier3.yaml; else echo "kustomize/kubectl not installed"; fi
