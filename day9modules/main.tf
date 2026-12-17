resource "aws_instance" "myec2"{
ami = var.ami_id
    instance_type = var.instance_type
   
    tags = {
        Name = "my-instance1"
    }

}

variable "instance_type" {
    description = "Type of instance to create"
    type        = string
    default     = ""
}
variable "ami_id" {
    description = "AMI ID to use for the instance"
    type        = string
    default     = ""
}