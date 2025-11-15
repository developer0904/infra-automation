resource "aws_instance" "web_server" {
  ami                    = "ami-0007c21b6e43803fc" # Ubuntu 22.04
  instance_type          = "t2.medium"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  associate_public_ip_address = true

  tags = {
    Name = "web-server"
  }
}

resource "aws_instance" "monitoring_server" {
  ami                    = "ami-0007c21b6e43803fc"
  instance_type          = "t2.medium"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  associate_public_ip_address = true

  tags = {
    Name = "monitoring-server"
  }
}
