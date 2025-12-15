resource "aws_dynamodb_table" "basic_dynamodb_table" {
  name = "dynamo_table"
  hash_key = "LockID"
  billing_mode = "PAY_PER_REQUEST"

  attribute {
    name = "LockID"
    type = "S"
  }
  tags = {
    name="dynamo_table"
  }
}