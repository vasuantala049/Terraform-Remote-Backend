terraform {
  backend "s3" {
    bucket = "terra-bucket-098"
    key = "terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "dynamo_table"
  }
}