plugin "aws" {
  enabled = true
  version = "0.48.0"
  source  = "github.com/terraform-linters/tflint-ruleset-aws"
}

# Example customizations:
# rule "aws_instance_invalid_type" {
#   enabled = true
# }
