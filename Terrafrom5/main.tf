resource "aws_instance" "myinstance1"{
ami = "ami-0956c0e8f810294ef"
    instance_type = "t3.micro"
   
    tags = {
        Name = "my-instance1"
    }

}
