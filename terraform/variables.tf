variable "aws_region" {
    default = "us-west-2"
}

variable "project_name" {
    description = "Nama project, dipakai sebagai prefix nama bucket"
    type        = string
}

variable "folders" {
    type    = set(string)
    default = ["employees", "education_levels", "performance_ratings", "rating_levels", "satisfaction_levels"]
}