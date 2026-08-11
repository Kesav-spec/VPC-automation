resource "aws_instance" "sample-dev" {
  ami                         = "ami-0051ef5f681e4db8d"
  associate_public_ip_address = true
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.dev.id
  tags                        = merge(local.common_tags, { Name = "sample-dev-ec2" })
  vpc_security_group_ids      = [aws_security_group.dev-http.id]
  lifecycle {
    create_before_destroy = true
  }
  root_block_device {
    volume_size = 10
    volume_type = "gp2"
  }
  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              EOF
}


resource "aws_security_group" "dev-http" {
  name        = "dev-sg"
  description = "Security group for dev environment"
  vpc_id      = aws_vpc.dev.id

}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.dev-http.id
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/24"

}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.dev-http.id
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/24"

}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.dev-http.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/24"
}