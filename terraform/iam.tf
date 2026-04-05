resource "aws_iam_policy" "s3_access_policy" {
    name        = "${var.project_name}-s3-policy"
    description = "Akses read ke HR Employees raw data bucket"
    policy      = jsonencode({
        "Version": "2012-10-17",
        "Statement": [
            {
                "Effect": "Allow",
                "Action": [
                    "s3:ListBucket",
                    "s3:GetBucketLocation"
                ],
                "Resource": aws_s3_bucket.raw_data_bucket.arn
            },
            {
                "Effect": "Allow",
                "Action": [
                    "s3:GetObject",
                    "s3:PutObject",
                    "s3:DeleteObject"
                ],
                "Resource": "${aws_s3_bucket.raw_data_bucket.arn}/*"
            }
        ]
    })
}

# Update after getting storage_aws_iam_user_arn and storage_aws_external_id from Snowflake storage integration created
resource "aws_iam_role" "snow_external_stage_role" {
    name                = "${var.project_name}-snow-role"
    assume_role_policy  = jsonencode({
        "Version": "2012-10-17",
        "Statement": [
            {
                "Sid": "Statement1",
                "Effect": "Allow",
                "Principal": {
                    "AWS": "${var.storage_aws_iam_user_arn}"
                },
                "Action": [
                    "sts:AssumeRole"
                ],
                "Condition": {
                    "StringEquals": {
                        "sts:ExternalId": "${var.storage_aws_external_id}"
                    }
                }
            }
        ]
    })
}

resource "aws_iam_role_policy_attachment" "snow_s3" {
    role        = aws_iam_role.snow_external_stage_role.name
    policy_arn  = aws_iam_policy.s3_access_policy.arn
}

# Add after getting Snowpipe SQS ARNs from Snowpipe created
resource "aws_sqs_queue_policy" "snowpipe_sqs_policy" {
    queue_url   = "https://sqs.${data.aws_region.current.name}.amazonaws.com/${data.aws_caller_identity.current.account_id}/${var.snowpipe_sqs_arn}"
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Sid    = "AllowS3SendMessage"
                Effect = "Allow"
                Principal = {
                    Service = "s3.amazonaws.com"
                }
                Action   = "sqs:SendMessage"
                Resource = var.snowpipe_sqs_arn
                Condition = {
                    ArnLike = {
                        "aws:SourceArn" = aws_s3_bucket.raw_data_bucket.arn
                    }
                }
            }
        ]
    })
}