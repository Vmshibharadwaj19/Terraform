resource "aws_vpc" "myvpc"{
    cidr_block = var.vpc_cidr
    tags = {
        Name = var.vpc_name
    }
    
}

resource "aws_subnet" "my-subnet" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = var.subnet_cidr
    
}
resource "aws_instance" "my-instance" {
    ami = "ami-0956c0e8f810294ef"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.my-subnet.id
    tags = {
        Name = "my-instance"
    }
}
resource "aws_instance" "my-instance1" {
    ami = "ami-0956c0e8f810294ef"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.my-subnet.id
    tags = {
        Name = "my-instance1"
    }
}