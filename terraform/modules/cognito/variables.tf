variable "name_prefix" {
  type        = string
  description = "Prefix for resource names."
}

variable "tags" {
  type        = map(string)
  description = "Tags"
  default     = {}
}

variable "create_userpool_domain" {
  type        = bool
  description = "Create Cognito hosted UI domain"
  default     = true
}

variable "aws_region" {
  type        = string
  description = "AWS region"
}
