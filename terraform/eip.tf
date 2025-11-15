resource "aws_eip" "web_eip" {
  
  instance = aws_instance.web_server.id

  tags = {
    Name = "web-server-eip"
  }
}

resource "aws_eip" "monitoring_eip" {
  
  instance = aws_instance.monitoring_server.id

  tags = {
    Name = "monitoring-server-eip"
  }
}
