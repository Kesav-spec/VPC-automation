locals {
  common_tags = {
    Name       = "dev"
    managed_by = "Terraform"
    project    = "resources"
    Costcenter = "12345"
  }
}


resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
  tags       = local.common_tags
}

resource "aws_subnet" "dev" {
  vpc_id     = aws_vpc.dev.id
  cidr_block = "10.0.1.0/24"
  tags       = local.common_tags
}

resource "aws_internet_gateway" "main-t" {
  vpc_id = aws_vpc.dev.id
  tags   = local.common_tags


}

resource "aws_route_table" "dev" {
  vpc_id = aws_vpc.dev.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main-t.id
  }
}

resource "aws_route_table_association" "dev" {
  subnet_id      = aws_subnet.dev.id
  route_table_id = aws_route_table.dev.id
}
