module "ec2"{
    source="../day9modules"
    instance_type = "t3.micro"
    ami_id = "ami-0956c0e8f810294ef"
}
module "vpc"{
    source="../day9modules/vpc"
    vpc_cidr = "10.0.0.0/16"
    vpc_name = "my-vpc"
}