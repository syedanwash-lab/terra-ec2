#s3
resource "aws_s3_bucket" "remote-s3-bucket" {
  bucket = "udan-batch11-remote-bucket"
  acl    = "private"

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_s3_bucket_versioning" "remote_s3_versioning" {
  bucket = aws_s3_bucket.remote-s3-bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

#dynamodb
resource "aws_dynamodb_table" "my-remote-dynamodb-table" {
  name           = "udan-batch11-remote-dynamodb-table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"
  

  attribute {
    name = "LockID"
    type = "S"
  }


}
