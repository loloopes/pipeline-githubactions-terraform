resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"
  tags       = local.name_vpc
}

resource "aws_subnet" "subnet" {
  count = 2

  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.0.${count.index + 1}.0/24"
  tags = {
    Name = "glcc-tf-subnet-${count.index == 0 ? "public" : "private"}-${count.index}"
  }
}
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
  tags   = local.name_igw
}

resource "aws_route_table" "route_table_public" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = local.route_table_public
}

resource "aws_route_table_association" "rta" {
  subnet_id      = aws_subnet.subnet[0].id
  route_table_id = aws_route_table.route_table_public.id
}

resource "aws_security_group" "security_group" {
  description = "Security group"
  vpc_id      = aws_vpc.vpc.id

  tags = local.security_group

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
