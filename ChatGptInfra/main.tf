
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

variable "enable_read_replica" {
  type    = bool
  default = false
}

variable "enable_cache" {
  type    = bool
  default = false
}

variable "cache_auth_token" {
  type      = string
  sensitive = true
  default   = null
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_ssm_parameter" "ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# ---------------- VPC ----------------

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "production-pattern-vpc"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main-igw"
  }
}

# Public subnet for lab EC2
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "public-app-subnet"
  }
}

# Two private DB/cache subnets in separate AZs
resource "aws_subnet" "private_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.10.0/24"
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "private-data-a"
  }
}

resource "aws_subnet" "private_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.20.0/24"
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name = "private-data-b"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-route-table"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# ---------------- Security Groups ----------------

# EC2 has no inbound SSH rule.
# Manage it through Systems Manager Session Manager.
resource "aws_security_group" "app" {
  name        = "app-server-sg"
  description = "Application server"
  vpc_id      = aws_vpc.main.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "app-server-sg"
  }
}

resource "aws_security_group" "db" {
  name   = "rds-mysql-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    description     = "MySQL from application EC2"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-mysql-sg"
  }
}

resource "aws_security_group" "cache" {
  name   = "elasticache-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    description     = "Redis from application EC2"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "elasticache-sg"
  }
}

# ---------------- RDS Subnet Group ----------------

resource "aws_db_subnet_group" "db" {
  name = "mysql-private-subnets"

  subnet_ids = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]

  tags = {
    Name = "mysql-private-subnets"
  }
}

# ---------------- RDS Primary ----------------

resource "aws_db_instance" "primary" {
  identifier           = "lab-mysql-primary"
  allocated_storage    = 20
  storage_type         = "gp3"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"

  username                    = "admin"
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.db.id]


  backup_window           = "03:00-04:00"
  maintenance_window      = "Mon:00:00-Mon:03:00"

  multi_az               = false
  publicly_accessible    = false

  deletion_protection    = false
  skip_final_snapshot    = true

  tags = {
    Name = "mysql-primary"
  }
}

# ---------------- Optional Read Replica ----------------

resource "aws_db_instance" "replica" {
  count = var.enable_read_replica ? 1 : 0

  identifier          = "lab-mysql-replica"
  replicate_source_db = aws_db_instance.primary.identifier

  instance_class       = "db.t3.micro"
  db_subnet_group_name = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.db.id]

  publicly_accessible = false
  skip_final_snapshot = true

  tags = {
    Name = "mysql-read-replica"
  }
}

# ---------------- Optional ElastiCache ----------------

resource "aws_elasticache_subnet_group" "cache" {
  name = "private-cache-subnets"

  subnet_ids = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]
}

resource "aws_elasticache_replication_group" "redis" {
  count = var.enable_cache ? 1 : 0

  replication_group_id = "lab-redis"
  description         = "Lab Redis cache"

  engine      = "redis"
  node_type   = "cache.t3.micro"
  num_cache_clusters = 1

  automatic_failover_enabled = false
  multi_az_enabled           = false

  subnet_group_name  = aws_elasticache_subnet_group.cache.name
  security_group_ids = [aws_security_group.cache.id]

  transit_encryption_enabled = true
  at_rest_encryption_enabled = true
  auth_token                 = var.cache_auth_token

  tags = {
    Name = "lab-redis"
  }
}

# ---------------- IAM Role for EC2 ----------------

resource "aws_iam_role" "ec2_role" {
  name = "lab-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# SSM access for Session Manager
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Allow only this EC2 role to retrieve the RDS secret
resource "aws_iam_role_policy" "secret_access" {
  name = "retrieve-rds-secret"
  role = aws_iam_role.ec2_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "secretsmanager:GetSecretValue"
      ]
      Resource = aws_db_instance.primary.master_user_secret[0].secret_arn
    }]
  })
}

resource "aws_iam_instance_profile" "ec2" {
  name = "lab-ec2-instance-profile"
  role = aws_iam_role.ec2_role.name
}

# ---------------- EC2 ----------------

resource "aws_instance" "app" {
  ami                         = data.aws_ssm_parameter.ami.value
  instance_type                = "t3.micro"
  subnet_id                    = aws_subnet.public.id
  vpc_security_group_ids       = [aws_security_group.app.id]
  iam_instance_profile         = aws_iam_instance_profile.ec2.name
  associate_public_ip_address  = true

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name = "lab-app-server"
  }
}

# ---------------- Outputs ----------------

output "rds_endpoint" {
  value = aws_db_instance.primary.address
}

output "rds_secret_arn" {
  value = aws_db_instance.primary.master_user_secret[0].secret_arn
}

output "ec2_instance_id" {
  value = aws_instance.app.id
}

output "read_replica_endpoint" {
  value = var.enable_read_replica ? aws_db_instance.replica[0].address : null
}

output "redis_endpoint" {
  value = var.enable_cache ? aws_elasticache_replication_group.redis[0].primary_endpoint_address : null
}
