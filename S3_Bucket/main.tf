terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-1"
}

resource "aws_s3_bucket" "basic_bucket" {
  bucket = "f135t4-s3-bucket"

  tags = {
    Name        = "Basic S3 Bucket"
    Environment = "dev"
  }
}

resource "aws_s3_bucket_public_access_block" "basic_bucket_block" {
  bucket = aws_s3_bucket.basic_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
