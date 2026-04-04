resource "aws_s3_bucket" "raw_data_bucket" {
    bucket      = "${var.project_name}-raw-data"
    tags    = {
        Project     = var.project_name
        ManagedBy   = "terraform"
    }
}

resource "aws_s3_object" "multi_folders" {
    bucket      = aws_s3_bucket.raw_data_bucket.id
    for_each    = var.folders
    key         = "${each.value}/"
}

resource "aws_s3_bucket_public_access_block" "public_access_block" {
    bucket      = aws_s3_bucket.raw_data_bucket.id
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "versioning" {
    bucket  = aws_s3_bucket.raw_data_bucket.id
    versioning_configuration {
        status  = "Enabled"
    }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encrypt" {
    bucket  = aws_s3_bucket.raw_data_bucket.id
    rule {
        apply_server_side_encryption_by_default {
            sse_algorithm   = "AES256"
        }
    }
}