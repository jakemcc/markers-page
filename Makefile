.DEFAULT_GOAL := help

.PHONY: help serve

help: ## Show this help message
	@grep -E '^[0-9a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
	 sort | \
	 awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

serve: ## Serve the docs directory locally
	python3 -m http.server 8000 --directory docs
