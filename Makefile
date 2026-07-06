.PHONY: fmt lint lint-local

fmt:
	terraform fmt -recursive

lint: fmt
	terraform init -backend=false
	tflint --init
	tflint
	@echo "✅ TFLint check passed successfully."

