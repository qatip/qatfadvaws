terraform {
  required_version = ">= 1.14.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "qatipadvaws-tfstate-{change-me}"
    key          = "default.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }

}

provider "aws" {
  region = var.region

## QA Lab specific:
  ignore_tags {
    key_prefixes = ["ca-"]
  }
}