provider "aws" {
    region = "us-east-1"
}

resource "aws_instance" "abhishek" {
    ami           = "ami-00fa360e28f425da0"
    instance_type = "t3.micro"
}

resource "aws_s3_bucket" "tf_state" {
  bucket = "worknabhishek-tf-state-20260529-v1"
}

resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-locks"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}