terraform {
  backend "s3" {
    bucket  = "dev-ec2-ami-snapshot-terraform-state"
    key     = "dev/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}

