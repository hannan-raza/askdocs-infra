variable "project_name" {
  description = "Short name prefix for all resources"
  type        = string
  default     = "askdocs"
}

variable "environment" {
  description = "Deployment environment or client identifier"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}