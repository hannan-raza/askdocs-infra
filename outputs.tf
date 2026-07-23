output "documents_bucket_name" {
  description = "Name of the S3 bucket holding uploaded documents"
  value       = aws_s3_bucket.documents.bucket
}

output "documents_bucket_arn" {
  value = aws_s3_bucket.documents.arn
}
