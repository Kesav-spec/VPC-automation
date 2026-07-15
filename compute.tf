resource "aws_instance" "sample-dev" {
  ami                         = "ami-08665958117a3e86a"
  associate_public_ip_address = true
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.dev.id
  tags                        = merge(local.common_tags, { Name = "sample-dev-ec2" })
  vpc_security_group_ids      = [aws_security_group.dev-http.id]
  root_block_device {
    volume_size = 10
    volume_type = "gp2"
  }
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