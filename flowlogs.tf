resource "aws_flow_log" "vpc_logs" {

  vpc_id = aws_vpc.main.id

  traffic_type = "ALL"

  log_destination_type = "s3"

  log_destination = aws_s3_bucket.flowlogs_bucket.arn
}