.PHONY: test test-cover vet quality clean

test: ## Run tests
	go test ./...

test-cover: ## Run tests with coverage
	go test -coverprofile=coverage.out ./...
	go tool cover -html=coverage.out -o coverage.html

vet: ## Run go vet
	go vet ./...

quality: vet test ## Vet and test without rewriting files

clean: ## Remove coverage output
	rm -f coverage.out coverage.html
