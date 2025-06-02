variable "profile" {
  type        = string
  description = "AWS profile name"
}

variable "aws_region" {
  type        = string
  description = "AWS region"
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
}

variable "vpc_cidr_range" {
  description = "VPC CIDR range"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone"
  type        = string
}

variable "public_cidr_range" {
  description = "Public CIDR range"
  type        = string
}

variable "jenkins_port" {
  description = "Jenkins application port"
  type        = string
}

variable "ami_id" {
  description = "ID of the created AMI"
  type        = string
}

variable "ec2_instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "route53_zone_id" {
  description = "The hosted zone ID in Route53"
  type        = string
}

variable "domain_name" {
  description = "Domain name configured in hosted zone"
  type        = string
}

variable "eip_allocation_id" {
  description = "lastic IP allocation ID"
  type        = string
}

variable "lets_encrypt_email" {
  description = "Let's Encrypt email"
  type        = string
}

variable "ec2_key_name" {
  description = "AWS EC2 key name"
  type        = string
}

variable "ec2_key_file" {
  description = "AWS EC2 key file"
  type        = string
}