output "api_id" {
  description = "API Gateway HTTP API ID"
  value       = module.apigw.api_id
}

output "api_base_url" {
  description = "Base URL for API Gateway stage"
  value       = module.apigw.api_base_url
}

output "api_routes" {
  description = "Deployed API routes"
  value       = module.apigw.routes
}

output "dynamodb_table_name" {
  description = "DynamoDB table name"
  value       = module.dynamodb.table_name
}

output "cognito_user_pool_id" {
  description = "Cognito User Pool ID"
  value       = module.cognito.user_pool_id
}

output "cognito_user_pool_client_id" {
  description = "Cognito User Pool App Client ID"
  value       = module.cognito.user_pool_client_id
}

output "cognito_issuer" {
  description = "Cognito issuer URL (for JWT validation)"
  value       = module.cognito.user_pool_issuer
}

output "frontend_bucket_name" {
  description = "S3 bucket for frontend assets"
  value       = module.frontend.bucket_name
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name"
  value       = module.frontend.cloudfront_domain_name
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = module.frontend.cloudfront_distribution_id
}


output "name_prefix" {
  description = "Actual name prefix applied to resources (includes random suffix)."
  value       = local.name_prefix
}


output "cognito_user_pool_domain" {
  description = "Cognito hosted UI domain (if created)"
  value       = module.cognito.user_pool_domain
}


output "lambda_functions" {
  description = "Map of lambda_key => function name"
  value       = module.lambda_api.lambda_function_names
}

output "lambda_invoke_arns" {
  description = "Map of lambda_key => invoke ARN"
  value       = module.lambda_api.lambda_invoke_arns
}
