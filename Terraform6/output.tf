output "my-vpc1-id" {
    value=aws_vpc.myvpc1.id
}

output "my-public-subnet1-id" {
    value=aws_subnet.subnet1.id
}

output "my-private-subnet1-id" {
    value=aws_subnet.subnet2.id
}

output "myinst1"{
    description="myinst1"
    value=aws_instance.myinst1.id
}

output "mysinst2"{
    description="mysinst2"
    value=aws_instance.mysinst2.id
}