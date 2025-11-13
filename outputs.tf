output "server_public_ip" {
  description = "The public IP address of the EC2 instance."
  value       = module.compute.public_ip
}

output "ssh_command" {
  description = "Command to SSH into the server."
  value       = "ssh -i YOUR-KEY.pem ubuntu@${module.compute.public_dns}"
}
