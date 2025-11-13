resource "aws_instance" "podman_server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  root_block_device {
    volume_size = 16
  }

  vpc_security_group_ids = [var.security_group_id]
  user_data              = var.user_data_script

  tags = {
    Name = "podman-server"
  }
}
