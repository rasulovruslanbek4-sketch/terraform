output "server_ip" {
  description = "Public IP of the web server"
  value       = aws_eip.web_eip.public_ip
}

output "server_url" {
  description = "Web site URL"
  value       = "http://${aws_eip.web_eip.public_ip}"
}

output "ssh_command" {
  description = "SSH command to connect"
  value       = "ssh -i ${var.private_key_path} ${var.server_user}@${aws_eip.web_eip.public_ip}"
}
