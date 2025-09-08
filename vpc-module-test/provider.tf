terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket = "82s-tf-remote-state" {
    key="vps-test"
    region="us-east-1"
    dynamodb_table="82s-state-locking"
    }
    
  }
}
provider "aws" {
    #configuration options
    region = "us-east-1"

}
