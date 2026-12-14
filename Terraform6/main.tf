resource "aws_vpc" "myvpc1"{
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "my-vpc1"
    }
}

resource "aws_subnet" "subnet1"{
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.myvpc1.id
    map_public_ip_on_launch  = true
    tags = {
        Name = "my-public-subnet1"
    }
}

resource "aws_subnet" "subnet2"{
    vpc_id=aws_vpc.myvpc1.id
    cidr_block = "10.0.2.0/24"
    tags={
        Name="my-private-subnet1"
    }
}
resource "aws_internet_gateway" "myig1"{
    vpc_id=aws_vpc.myvpc1.id
    tags={
        Name="my-igw1"
    }
}

resource "aws_route_table" "myrt1"{
    vpc_id=aws_vpc.myvpc1.id
route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myig1.id
    }

    tags={
        Name="my-public-rt1"
    }

}
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.subnet1.id
  route_table_id = aws_route_table.myrt1.id
}
resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name = "my-nat-eip"
  }
}

resource "aws_nat_gateway" "mynat1" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.subnet1.id

  tags = {
    Name = "my-nat1"
  }

  depends_on = [aws_internet_gateway.myig1]
}
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.myvpc1.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.mynat1.id
  }

  tags = {
    Name = "my-private-rt1"
  }
}
resource "aws_route_table_association" "private_assoc" {
  subnet_id      = aws_subnet.subnet2.id
  route_table_id = aws_route_table.private_rt.id
}
resource "aws_security_group" "my-sg1" {
  name        = "my-sg1"
  description = "Allow SSH and HTTP inbound traffic"
  vpc_id      = aws_vpc.myvpc1.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }
  ingress {
    from_port   = 80
    to_port     = 80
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
resource "aws_security_group" "my-sg2" {
  name        = "my-sg2"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_vpc.myvpc1.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    security_groups = [aws_security_group.my-sg1.id]
  }

  egress{
    from_port =0
    to_port=0
    protocol="-1"
    cidr_blocks=["0.0.0.0/0"]
  }

}

resource "aws_instance" "myinst1"{
    ami = "ami-0956c0e8f810294ef"
    instance_type = "t3.micro"
    subnet_id=aws_subnet.subnet1.id
    
    tags = {
        Name = "my-instance1"
    }
    vpc_security_group_ids = [aws_security_group.my-sg1.id]
}

resource "aws_instance" "mysinst2"{
    ami = "ami-0956c0e8f810294ef"
   instance_type="t3.micro"
   subnet_id=aws_subnet.subnet2.id
   associate_public_ip_address=false
   tags={
    Name="my-instance2"
   }
   vpc_security_group_ids=[aws_security_group.my-sg1.id]
}