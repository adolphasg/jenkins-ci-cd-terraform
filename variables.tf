# variables.tf
variable "ami_id" {
  description = "AMI ID for the Jenkins server"
  type        = string
  default     = null
}

variable "instance_type" {
  description = "EC2 instance type for Jenkins server"
  type        = string
  default     = "t2.micro"
}

variable "user_data_file" {
  description = "Path to the user data script file"
  type        = string
  default     = "install_jenkins.sh"
}

variable "jenkins_sg_name" {
  description = "Name of the Jenkins security group"
  type        = string
  default     = "jenkins-security-group"
}

variable "jenkins_sg_description" {
  description = "Description for the Jenkins security group"
  type        = string
  default     = "Security group for Jenkins server with SSH and web access"
}

variable "ssh_port" {
  description = "SSH port number"
  type        = number
  default     = 22
}

variable "https_port" {
  description = "HTTPS port number"
  type        = number
  default     = 443
}

variable "jenkins_port" {
  description = "Jenkins web interface port"
  type        = number
  default     = 8080
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks allowed for SSH access"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "https_cidr_blocks" {
  description = "CIDR blocks allowed for HTTPS access"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "jenkins_web_cidr_blocks" {
  description = "CIDR blocks allowed for Jenkins web interface access"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "egress_cidr_blocks" {
  description = "CIDR blocks for outbound traffic"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "bucket_name" {
  description = "S3 bucket name for Jenkins artifacts (must be globally unique)"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., Development, Production, Staging)"
  type        = string
  default     = "Development"
}

variable "project_name" {
  description = "Project name for resource tagging"
  type        = string
  default     = "Jenkins-Terraform-Deployment"
}

variable "jenkins_server_name" {
  description = "Name tag for Jenkins server"
  type        = string
  default     = "Jenkins-Server"
}

variable "jenkins_sg_tag_name" {
  description = "Name tag for Jenkins security group"
  type        = string
  default     = "Jenkins-Security-Group"
}

variable "s3_bucket_tag_name" {
  description = "Name tag for S3 bucket"
  type        = string
  default     = "Jenkins-Build-Artifacts"
}

variable "block_public_acls" {
  description = "Whether to block public ACLs on S3 bucket"
  type        = bool
  default     = true
}

variable "block_public_policy" {
  description = "Whether to block public bucket policies on S3 bucket"
  type        = bool
  default     = true
}

variable "ignore_public_acls" {
  description = "Whether to ignore public ACLs on S3 bucket"
  type        = bool
  default     = true
}

variable "restrict_public_buckets" {
  description = "Whether to restrict public bucket policies on S3 bucket"
  type        = bool
  default     = true
}

variable "use_dynamic_ami" {
  description = "Whether to use dynamic AMI lookup instead of specified AMI ID"
  type        = bool
  default     = false
}

variable "ami_name_filter" {
  description = "Name filter for dynamic AMI lookup"
  type        = list(string)
  default     = ["amzn2-ami-hvm-*-x86_64-gp2"]
}

variable "ami_owners" {
  description = "Owners for dynamic AMI lookup"
  type        = list(string)
  default     = ["amazon"]
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}