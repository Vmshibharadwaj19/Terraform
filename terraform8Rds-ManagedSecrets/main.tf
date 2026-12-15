resource "aws_vpc" "myvpc"{
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "myvpc-1"
    }
    
}

resource "aws_subnet" "my-subnet" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "ap-southeast-2a"
}
resource "aws_subnet" "my-subnet-2" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = "10.0.2.0/24"
    availability_zone = "ap-southeast-2b"

}

resource "aws_security_group" "mydbsecuritygroup" {
  name        = "mydb-security-group"
  description = "Security group for RDS instance"
  vpc_id      = aws_vpc.myvpc.id

  ingress {
    from_port   = 3306
    to_port     = 3306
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

resource "aws_db_subnet_group" "mydbsubnetgroup" {
  name       = "mydb-subnet-group"
  subnet_ids = [aws_subnet.my-subnet.id, aws_subnet.my-subnet-2.id]

  tags = {
    Name = "mydb-subnet-group"
  }
}



resource "aws_db_instance" "mydb" {
  allocated_storage           = 20
  engine                     = "mysql"
  engine_version             = "8.0"
  instance_class             = "db.t3.micro"

 manage_master_user_password = true // password is managed by AWS Secrets Manager
username                    = "admin"

  parameter_group_name        = "default.mysql8.0"

  db_subnet_group_name       = aws_db_subnet_group.mydbsubnetgroup.name
  vpc_security_group_ids     = [aws_security_group.mydbsecuritygroup.id]

  maintenance_window         = "Mon:00:00-Mon:03:00"
  backup_window              = "03:00-06:00"

  backup_retention_period    = 7
  skip_final_snapshot        = false
  deletion_protection        = true

  tags = {
    Name = "mydb-instance"
  }
}