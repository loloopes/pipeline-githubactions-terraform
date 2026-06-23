locals {
  tags = {
    environment = "development"
    managed_by  = "terraform"
  }

  name_vpc = {
    Name = "glcc-tf-vpc"
  }

  name_subnet_public = {
    Name = "glcc-tf-subnet-public"
  }

  name_subnet_private = {
    Name = "glcc-tf-subnet-private"
  }

  name_igw = {
    Name = "glcc-tf-igw"
  }

  route_table_public = {
    Name = "glcc-tf-route-table-public"
  }

  security_group = {
    Name = "glcc-tf-security-group"
  }
}