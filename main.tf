# Find the latest Ubuntu 24.04 (Noble Numbat) AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical's official AWS account ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd*/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Networking Module: Creates the security group
module "networking" {
  source = "./modules/networking"
}

# Compute Module: Creates the EC2 instance
module "compute" {
  source = "./modules/compute"

  ami_id            = data.aws_ami.ubuntu.id
  instance_type     = var.instance_type
  key_name          = var.key_name
  security_group_id = module.networking.security_group_id
  user_data_script  = file("${path.module}/scripts/podman.sh")
}
