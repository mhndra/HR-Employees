variable "aws_region" {
    default = "us-west-2"
}

variable "project_name" {
    description = "Project name for prefix bucket"
    type        = string
}

variable "folders" {
    type    = set(string)
    default = ["employees", "education_levels", "performance_ratings", "rating_levels", "satisfaction_levels"]
}

variable "storage_aws_iam_user_arn" {
    description = "Snowflake Storage Integration IAM User ARN"
    type        = string
}

variable "storage_aws_external_id" {
    description = "Snowflake Storage Integration External ID"
    type        = string
}