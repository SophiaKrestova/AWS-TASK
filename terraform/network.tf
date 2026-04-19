# Create a VPC
resource "aws_vpc" "vpc" {
  cidr_block        = "10.0.0.0/16"

  tags = {
    Name = "example-vpc"
  }
}

resource "aws_subnet" "main" {
  vpc_id            = aws_vpc.vpc.id
  availability_zone = "eu-central-1a"
  cidr_block        = "10.0.1.0/24"

  tags = {
    Name = "main-subnet"
  }
}

resource "aws_route_table" "this-rt" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "main-route-table"
  }
  
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.main.id
  route_table_id = aws_route_table.this-rt.id
  
}

resource "aws_internet_gateway" "this-igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "main-igw"
  }
  
}

resource "aws_route" "internet_access" {
  route_table_id         = aws_route_table.this-rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this-igw.id
  
}