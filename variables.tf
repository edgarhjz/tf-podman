variable "aws_region" {
  description = "The AWS region to deploy resources in."
  type        = string
}

variable "instance_type" {
  description = "The EC2 instance type."
  type        = string
}

variable "key_name" {
  description = "Name of your existing AWS EC2 Key Pair for SSH access."
  type        = string
}
