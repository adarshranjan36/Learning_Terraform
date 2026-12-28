output "workspace_name" {
  value = terraform.workspace
}
output "bucket_name" {
  value = aws_s3_bucket.bkt.bucket
}
output "bucket_id" {
  value = aws_s3_bucket.bkt.id
}