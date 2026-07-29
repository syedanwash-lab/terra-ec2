resource aws_s3_bucket "my_s3_bucket" {
  bucket = "udaan-bact11-new-bucket"
    tags = {
        Name        = "udaan-bact11-new-bucket"
        Environment = "Dev"
    }
}

variable state_table_name{
    type = string
  default = "udaan-bact11-tf-state-lock"
}
resource "aws_dynamodb_table" "my_state_table" {
  name         = var.state_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = var.state_table_name
    Environment = "Dev"
  }
}