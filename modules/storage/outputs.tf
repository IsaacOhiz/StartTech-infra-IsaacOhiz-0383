output "frontend_bucket_name" {
  value = aws_s3_bucket.frontend.bucket
}

output "assets_bucket_name" {
  value = aws_s3_bucket.assets.bucket
}
