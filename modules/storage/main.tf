resource "aws_s3_bucket" "frontend" {
  bucket = "starttech-frontend-eu-0383"

  tags = {
    Name        = "StartTech Frontend Bucket"
    Environment = "prod"
  }
}

resource "aws_s3_bucket" "assets" {
  bucket = var.bucket_name

  tags = {
    Name = var.bucket_name
  }
}
