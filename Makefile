.DEFAULT_GOAL := help
PORT ?= 8000

.PHONY: help install check serve

help: ## List targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

install: ## Install the linter (Node from .node-version via fnm)
	npm install

check: ## Lint simple.css with stylelint
	npx stylelint simple.css

serve: ## Serve the demo page on localhost (PORT=8000)
	python3 -m http.server $(PORT)
