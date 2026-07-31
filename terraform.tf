terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "udan-batch11-remote-bucket"
    key            = "terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "udan-batch11-remote-dynamodb-table"

  }
}
