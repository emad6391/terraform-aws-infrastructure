terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket"
    key            = "three-tier/dev/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "terraform-locks"
  }
}