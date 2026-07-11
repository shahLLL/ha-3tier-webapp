all: help
help:
	@printf "🔵 Use \e[1;34m%-14s\e[0m to \e[1;34m💻 Initialize Project\e[0m\n" "make init"
	@printf "⚪️ Use \e[1;34m%-14s\e[0m to \e[1;34m👔 Format Terraform Code\e[0m\n" "make fmt"
	@printf "🔵 Use \e[1;34m%-14s\e[0m to \e[1;34m🧼 Run Linter\e[0m\n" "make lint"
	@printf "⚪️ Use \e[1;34m%-14s\e[0m to \e[1;34m🧱 Build Project\e[0m\n" "make build"
	@printf "🔵 Use \e[1;34m%-14s\e[0m to \e[1;34m👀 View Planned Changes\e[0m\n" "make plan"
	@printf "⚪️ Use \e[1;34m%-14s\e[0m to \e[1;34m🚀 Deploy Infrastructure\e[0m\n" "make deploy"
	@printf "🔵 Use \e[1;34m%-14s\e[0m to \e[1;34m🧨 Destroy Infrastructure\e[0m\n" "make destroy"

init:
	terraform init -backend=false
fmt:
	terraform fmt -recursive
lint:
	tflint --init && if tflint; then echo "✅ TFLint check passed successfully."; fi
build:
	@$(MAKE) fmt && $(MAKE) init && $(MAKE) lint && echo "✅ Build Successful"
plan:
	terraform plan
deploy:
	terraform apply
destroy:
	terraform destroy
