variable "name_prefix" {
  type        = string
  description = "Prefix for resource names."
}

variable "bucket_base_name" {
  type        = string
  description = "Base name for the S3 bucket; random suffix will be appended."
}

variable "tags" {
  type        = map(string)
  description = "Tags"
  default     = {}
}
