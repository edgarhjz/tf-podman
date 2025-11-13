variable "ami_id" {
  description = "The AMI ID for the EC2 instance."
  type        = string
}

variable "instance_type" {
  description = "The EC2 instance type."
  type        = string
}

variable "key_name" {
  description = "The name of the EC2 key pair for SSH."
  type        = string
}

variable "security_group_id" {
  description = "The ID of the security group to attach."
  type        = string
}

variable "user_data_script" {
  description = "The boot script to install Podman."
  type        = string
}
