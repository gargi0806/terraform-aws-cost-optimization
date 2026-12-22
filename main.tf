terraform {
  required_version = ">= 1.6"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}
provider "aws" {
  region = var.region
  default_tags {
    tags = { Project = "cost-optimization-lab", Environment = "sandbox", ManagedBy = "Terraform" }
  }
}
variable "region" {
  type    = string
  default = "ap-south-1"
}
variable "enable_sandbox" {
  description = "Explicit opt-in to billable resources. Review plan and budget before enabling."
  type        = bool
  default     = false
}
resource "aws_vpc" "lab" {
  count                = var.enable_sandbox ? 1 : 0
  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
}
resource "aws_subnet" "private" {
  count                   = var.enable_sandbox ? 1 : 0
  vpc_id                  = aws_vpc.lab[0].id
  cidr_block              = "10.20.1.0/24"
  map_public_ip_on_launch = false
}
resource "aws_security_group" "private" {
  count       = var.enable_sandbox ? 1 : 0
  name_prefix = "cost-lab-"
  description = "Isolated sandbox with no ingress or egress rules"
  vpc_id      = aws_vpc.lab[0].id
}
data "aws_ami" "linux" {
  count       = var.enable_sandbox ? 1 : 0
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-6.1-x86_64"]
  }
}
resource "aws_instance" "lab" {
  count                       = var.enable_sandbox ? 1 : 0
  ami                         = data.aws_ami.linux[0].id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.private[0].id
  associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.private[0].id]
  metadata_options {
    http_tokens = "required"
  }
  root_block_device {
    encrypted             = true
    volume_type           = "gp3"
    volume_size           = 8
    delete_on_termination = true
  }
}
resource "aws_s3_bucket" "lab" {
  count         = var.enable_sandbox ? 1 : 0
  bucket_prefix = "cost-opt-lab-"
  force_destroy = false
}
resource "aws_s3_bucket_public_access_block" "lab" {
  count                   = var.enable_sandbox ? 1 : 0
  bucket                  = aws_s3_bucket.lab[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
output "sandbox_enabled" { value = var.enable_sandbox }
