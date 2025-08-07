# main.tf

# Data source for dynamic AMI lookup (optional)
data "aws_ami" "jenkins" {
  count       = var.use_dynamic_ami ? 1 : 0
  most_recent = true
  owners      = var.ami_owners

  filter {
    name   = "name"
    values = var.ami_name_filter
  }
}

# Local values for computed tags and AMI selection
locals {
  ami_id = var.use_dynamic_ami ? data.aws_ami.jenkins[0].id : var.ami_id

  common_tags = merge(
    {
      Environment = var.environment
      Project     = var.project_name
    },
    var.common_tags
  )
}

# Jenkins EC2 instance
resource "aws_instance" "jenkins" {
  ami           = local.ami_id
  instance_type = var.instance_type
  user_data     = file(var.user_data_file)

  vpc_security_group_ids = [aws_security_group.jenkins_sg.id]

  tags = merge(
    local.common_tags,
    {
      Name = var.jenkins_server_name
    }
  )
}

# Security group for Jenkins server with controlled access
resource "aws_security_group" "jenkins_sg" {
  name        = var.jenkins_sg_name
  description = var.jenkins_sg_description

  # SSH access rule
  ingress {
    description = "SSH access"
    from_port   = var.ssh_port
    to_port     = var.ssh_port
    protocol    = "tcp"
    cidr_blocks = var.ssh_cidr_blocks
  }

  # HTTPS access rule
  ingress {
    description = "Allow HTTPS Traffic"
    from_port   = var.https_port
    to_port     = var.https_port
    protocol    = "tcp"
    cidr_blocks = var.https_cidr_blocks
  }

  # Jenkins web interface access rule
  ingress {
    description = "Jenkins web interface access"
    from_port   = var.jenkins_port
    to_port     = var.jenkins_port
    protocol    = "tcp"
    cidr_blocks = var.jenkins_web_cidr_blocks
  }

  # Outbound traffic rule
  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.egress_cidr_blocks
  }

  tags = merge(
    local.common_tags,
    {
      Name = var.jenkins_sg_tag_name
    }
  )
}

# S3 bucket for storing Jenkins build artifacts
resource "aws_s3_bucket" "jenkins_artifacts" {
  bucket = var.bucket_name

  tags = merge(
    local.common_tags,
    {
      Name = var.s3_bucket_tag_name
    }
  )
}

# S3 bucket public access block for security
resource "aws_s3_bucket_public_access_block" "jenkins_artifacts_pab" {
  bucket = aws_s3_bucket.jenkins_artifacts.id

  block_public_acls       = var.block_public_acls
  block_public_policy     = var.block_public_policy
  ignore_public_acls      = var.ignore_public_acls
  restrict_public_buckets = var.restrict_public_buckets
}