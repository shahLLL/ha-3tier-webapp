terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      # Intentional failing constraint for testing CI lint failure
      version = "= 0.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }

  required_version = ">= 1.2"
}