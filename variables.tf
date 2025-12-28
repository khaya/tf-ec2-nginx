variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "af-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t4g.nano"
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "ubuntu-ec2-nginx"
}

variable "security_group_name" {
  description = "Name for the security group"
  type        = string
  default     = "ubuntu-ec2-sg"
}

variable "key_pair_name" {
  description = "AWS key pair name for SSH access"
  type        = string
  default     = null
  validation {
    condition = var.key_pair_name != null && var.key_pair_name != ""
    error_message = "You must specify a key pair name for SSH access."
  }
}