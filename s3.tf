resource "aws_s3_bucket" "flowlogs_bucket" {
  bucket = "sonali-vpc-flowlogs-bucket-2026"

  tags = {
    Name = "vpc-flowlogs-bucket"
  }
}