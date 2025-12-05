resource "aws_s3_bucket" "website" {
bucket =  var.bucket_name
}

resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.website.id  # Fill this in!
  key          = "index.html"        # The name inside S3
  source       = "${path.module}/index.html"        # The name on your computer
  content_type = "text/html"
}

resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.website.id

  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.website.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.website.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.website.arn}/*"  # Fill in the blank!
      },
    ]
  })

  depends_on = [
    aws_s3_bucket_public_access_block.public_access
  ]  
}

output "website_url" {
  description = "The URL of the static website"
  value       = aws_s3_bucket_website_configuration.website.website_endpoint
}

