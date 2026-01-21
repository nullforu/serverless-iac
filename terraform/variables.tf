variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-northeast-2"
}

variable "project_name" {
  description = "Resource naming prefix (human-friendly)."
  type        = string
  default     = "serverless-board"
}

variable "frontend_bucket_base_name" {
  description = "Base name for the frontend S3 bucket. Random suffix will be appended."
  type        = string
  default     = "serverless-board-frontend"
}

variable "tags" {
  description = "Common tags to apply to resources."
  type        = map(string)
  default     = {}
}

variable "cors_allow_origins" {
  description = "CORS allow origins for API Gateway."
  type        = list(string)
  default     = ["*"]
}

variable "cors_allow_headers" {
  description = "CORS allow headers for API Gateway."
  type        = list(string)
  default     = ["content-type", "authorization"]
}

variable "cors_allow_methods" {
  description = "CORS allow methods for API Gateway."
  type        = list(string)
  default     = ["GET", "POST", "PUT", "DELETE", "OPTIONS"]
}

variable "create_cognito_domain" {
  description = "Whether to create a Cognito hosted UI domain (useful for hosted UI auth flows). Domain will be unique with random suffix."
  type        = bool
  default     = true
}
