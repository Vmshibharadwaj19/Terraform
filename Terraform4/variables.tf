variable "region"{
    description = "The AWS region to create resources in"
    default = ""
}

variable "vpc_cidr"{
    description = "The cidr range for my vpc"
    default = ""
}

variable "subnet_cidr"{
    description = "The cidr range for my subnet"
    default = ""
}

variable "vpc_name"{
    description = "The name of the vpc"
    default = ""
}