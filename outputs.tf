output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.ubuntu_instance.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.ubuntu_instance.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.ubuntu_instance.public_dns
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.ubuntu_instance.private_ip
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.ec2_security_group.id
}

output "nginx_url" {
  description = "URL to access the nginx server"
  value       = "http://${aws_instance.ubuntu_instance.public_ip}"
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i ${var.key_pair_name}.pem ubuntu@${aws_instance.ubuntu_instance.public_ip}"
}