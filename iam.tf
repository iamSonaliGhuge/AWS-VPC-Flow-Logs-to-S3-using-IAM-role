resource "aws_iam_role" "flowlogs_role" {
  name = "vpc-flowlogs-role-sonali"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}
resource "aws_iam_role_policy" "flowlogs_policy" {
  name = "flowlogs-policy"
  role = aws_iam_role.flowlogs_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject"
        ]
        Resource = "${aws_s3_bucket.flowlogs_bucket.arn}/*"
      }
    ]
  })
}