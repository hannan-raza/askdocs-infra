resource "aws_sqs_queue" "ingestion_dlq" {
  name                      = "${var.project_name}-${var.environment}-ingestion-dlq"
  message_retention_seconds = 1209600
}

resource "aws_sqs_queue" "ingestion" {
  name                       = "${var.project_name}-${var.environment}-ingestion"
  visibility_timeout_seconds = 300
  message_retention_seconds  = 345600
  receive_wait_time_seconds  = 20

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.ingestion_dlq.arn
    maxReceiveCount     = 3
  })
}

output "ingestion_queue_url" {
  value = aws_sqs_queue.ingestion.url
}