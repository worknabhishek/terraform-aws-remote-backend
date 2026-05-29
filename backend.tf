terraform {
  backend "s3" {
    bucket = "worknabhishek-tf-state-20260529-v1"
    key = "dev/terraform.tfstate"
    region = "us-east-1"

        dynamodb_table = "terraform-locks"
  }
}

