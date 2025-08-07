# outputs.tf

output "jenkins_server_public_ip" {
  description = "The public IP address of the Jenkins EC2 instance"
  value       = aws_instance.jenkins.public_ip
}

output "jenkins_server_public_dns" {
  description = "The public DNS name of the Jenkins EC2 instance"
  value       = aws_instance.jenkins.public_dns
}

output "jenkins_web_url" {
  description = "The URL to access the Jenkins web interface"
  value       = "http://${aws_instance.jenkins.public_dns}:${var.jenkins_port}"
}

output "s3_bucket_name" {
  description = "The name of the S3 bucket for Jenkins artifacts"
  value       = aws_s3_bucket.jenkins_artifacts.bucket
}

output "s3_bucket_arn" {
  description = "The ARN of the S3 bucket for Jenkins artifacts"
  value       = aws_s3_bucket.jenkins_artifacts.arn
}

output "jenkins_security_group_id" {
  description = "The ID of the Jenkins security group"
  value       = aws_security_group.jenkins_sg.id
}

