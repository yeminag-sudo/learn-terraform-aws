variable "instance_name" {
  description = "Value of the Name tag for the EC2 instance"
  type        = string
  default     = "Learn-Terraform-EC2"
}
variable "aws_region" {
  description = "Value of the region for the EC2 instance"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Name of the bucket"
  type = string
}