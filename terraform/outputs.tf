output "web_server_ip" {
  value = aws_eip.web_eip.public_ip
}

output "monitoring_server_ip" {
  value = aws_eip.monitoring_eip.public_ip
}
