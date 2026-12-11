resource "aws_instance" "my-ec2_instance" {
  ami           = var.ami_id   // Use the variable for the AMI ID
  instance_type = "t3.micro"
  tags = {
    Name = "MyEC2Instance"
  }
}