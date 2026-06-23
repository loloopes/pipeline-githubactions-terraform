output "bucket_id" {
  description = "The ID of the bucket"
  value       = aws_s3_bucket.bucket.id
  sensitive   = false
}

output "bucket_versioning_id" {
  description = "The ID of the bucket versioning"
  value       = aws_s3_bucket_versioning.bucket_versioning.id
  sensitive   = false
}

output "bucket_arn" {
  description = "The ARN of the bucket"
  value       = aws_s3_bucket.bucket.arn
  sensitive   = false
}

output "subnet_0_id" {
  description = "The ID of the public subnet"
  value       = aws_subnet.subnet[0].id
}

output "subnet_1_id" {
  description = "The ID of the private subnet"
  value       = aws_subnet.subnet[1].id
}

output "security_group_id" {
  description = "The ID of the security group"
  value       = aws_security_group.security_group.id
}

output "vm_ip" {
  description = "The IP of the VM"
  value       = aws_instance.vm.public_ip
}