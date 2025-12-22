terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      # The AWS provider is currently in the v6 series; this module is compatible with v4+.
      version = ">= 4.0"
    }
  }
}
