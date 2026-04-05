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

# Add after getting Snowpipe SQS ARNs from Snowpipe created
resource "aws_s3_bucket_notification" "hr_raw_data_notification" {
    bucket      = aws_s3_bucket.raw_data_bucket.id
    # Iterate block generation
    dynamic "queue" {
        for_each    = var.folders
        content {
            id              = "notify-${queue.key}"
            queue_arn       = var.snowpipe_sqs_arn
            events          = ["s3:ObjectCreated:*"]
            filter_prefix   = "${queue.key}/"
            filter_suffix   = ".csv"
        }
    }
    depends_on  = [aws_sqs_queue_policy.snowpipe_sqs_policy]
}