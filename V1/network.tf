provider "aws" {

  region = "us-west-1"

}

resource "aws_vpc" "vpc-label" {
  cidr_block = "192.168.0.0/16"
  tags = {
    Name = "tf-vpc"
  }

}

resource "aws_subnet" "websubnet-tf-label" {
  vpc_id            = aws_vpc.vpc-label.id
  cidr_block        = "192.168.1.0/24"
  availability_zone = "us-west-1a"

  tags = {
    Name = "tf-web-subnet"
  }

}


resource "aws_subnet" "appsubnet-tf-label" {
  vpc_id            = aws_vpc.vpc-label.id
  cidr_block        = "192.168.2.0/24"
  availability_zone = "us-west-1a"

  tags = {
    Name = "tf-app-subnet"
  }

}

resource "aws_subnet" "dbsubnet-tf-label" {
  vpc_id            = aws_vpc.vpc-label.id
  cidr_block        = "192.168.3.0/24"
  availability_zone = "us-west-1a"

  tags = {
    Name = "tf-db-subnet"
  }

}

resource "aws_internet_gateway" "tf-internetgateway-label" {


  vpc_id = aws_vpc.vpc-label.id
  tags = {
    Name = "tf-igw-tag"
  }
}

# resource "aws_internet_gateway_attachment" "tf-attachigwtovpc-label" {
#   internet_gateway_id = aws_internet_gateway.tf-internetgateway-label.id
#   vpc_id              = aws_vpc.vpc-label.id

# }




resource "aws_route_table_association" "tf-publicroutetable-subnetassociation" {
  subnet_id      = aws_subnet.websubnet-tf-label.id
  route_table_id = aws_route_table.tf-public-rtcreation-label.id


}

resource "aws_route_table_association" "tf-private-app-routetable-subnetassociation" {
  subnet_id      = aws_subnet.appsubnet-tf-label.id
  route_table_id = aws_route_table.tf-private-rtcreation-label.id


}

resource "aws_route_table_association" "tf-private-db-routetable-subnetassociation" {
  subnet_id      = aws_subnet.dbsubnet-tf-label.id
  route_table_id = aws_route_table.tf-private-rtcreation-label.id


}

resource "aws_route_table" "tf-public-rtcreation-label" {
  vpc_id = aws_vpc.vpc-label.id
  tags = {
    Name = "tf-publicroute"
  }

}

resource "aws_route_table" "tf-private-rtcreation-label" {
  vpc_id = aws_vpc.vpc-label.id
  tags = {
    Name = "tf-privateroute"
  }

}

resource "aws_route" "tf-publicsubnet-internetroute" {
  route_table_id         = aws_route_table.tf-public-rtcreation-label.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.tf-internetgateway-label.id

}

