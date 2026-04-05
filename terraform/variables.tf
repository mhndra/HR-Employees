variable "aws_region" {
    description = "AWS region"
    type        = string
}

variable "project_name" {
    description = "Project name for prefix bucket"
    type        = string
}

variable "storage_aws_iam_user_arn" {
    description = "Snowflake storage integration IAM user ARN"
    type        = string
}

variable "storage_aws_external_id" {
    description = "Snowflake storage integration external ID"
    type        = string
}

variable "folders" {
    description = "Set of folder names in bucket"
    type        = set(string)
    default     = ["employees", "education_levels", "performance_ratings", "rating_levels", "satisfaction_levels"]
}

variable "snowpipe_sqs_arn" {
    description = "Snowpipe SQS ARN by AWS region"
    type        = map(string)
    sensitive   = true
}