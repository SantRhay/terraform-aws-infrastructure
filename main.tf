resource "aws_vpc" "devops_vpc" {

  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "devops-vpc"
  }

}

resource "aws_subnet" "devops_subnet" {

  vpc_id = aws_vpc.devops_vpc.id
  cidr_block = "10.0.1.0/24"

  availability_zone = "us-east-1a"

  tags = {
    Name = "devops-subnet"
  }

}

resource "aws_internet_gateway" "devops_igw" {

  vpc_id = aws_vpc.devops_vpc.id

  tags = {
    Name = "devops-igw"
  }

}

resource "aws_security_group" "devops_sg" {

  vpc_id = aws_vpc.devops_vpc.id

  ingress {

    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  ingress {

    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  egress {

    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = {
    Name = "devops-security-group"
  }

}

resource "aws_instance" "devops_server" {

  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"

  subnet_id = aws_subnet.devops_subnet.id

  vpc_security_group_ids = [
    aws_security_group.devops_sg.id
  ]

  tags = {
    Name = "DevOps-Terraform-Server"
  }

}
