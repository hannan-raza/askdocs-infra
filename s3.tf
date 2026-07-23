resource "aws_s3_bucket" "documents" {
  bucket        = "${var.project_name}-${var.environment}-docs-4471"
  force_destroy = true
}