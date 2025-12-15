resource "aws_s3_bucket" "terra_bucket" {
  bucket = "terra-bucket-098"
  tags = {
    Name="terra-bucket-098"
   
  }
}