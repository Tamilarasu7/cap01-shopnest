resource "aws_kms_key" "signing" {
  description             = "KMS key for retail portal signing-key bucket"
  enable_key_rotation     = true
  deletion_window_in_days = 7
  tags                    = local.tags
}
resource "aws_kms_alias" "signing" {
  name          = "alias/${local.name}-signing"
  target_key_id = aws_kms_key.signing.key_id
}
resource "aws_s3_bucket" "signing" {
  bucket_prefix = "${local.name}-signing-"
  force_destroy = false
  tags          = local.tags
}
resource "aws_s3_bucket_public_access_block" "signing" {
  bucket                  = aws_s3_bucket.signing.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_versioning" "signing" {
  bucket = aws_s3_bucket.signing.id
  versioning_configuration { status = "Enabled" }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "signing" {
  bucket = aws_s3_bucket.signing.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.signing.arn
    }
    bucket_key_enabled = true
  }
}
resource "aws_s3_bucket_policy" "signing" {
  bucket     = aws_s3_bucket.signing.id
  policy     = jsonencode({ Version = "2012-10-17", Statement = [{ Sid = "DenyInsecureTransport", Effect = "Deny", Principal = "*", Action = "s3:*", Resource = [aws_s3_bucket.signing.arn, "${aws_s3_bucket.signing.arn}/*"], Condition = { Bool = { "aws:SecureTransport" = "false" } } }] })
  depends_on = [aws_s3_bucket_public_access_block.signing]
}
