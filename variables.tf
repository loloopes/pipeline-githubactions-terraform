variable "region" {
  description = "The region to deploy the resources to"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
  default     = "glcc-tf-bucket"
}

variable "aws_key_pub" {
  description = "Public key for the AWS key pair"
  type        = string
  default     = "./aws-key.pub"
}