provider "aws"{
    region = "ap-southeast-2"
}




resource "aws_instance" "myec2"{
   
   instance_type = "t3.micro"
   ami = "ami-0956c0e8f810294ef"
   depends_on = [aws_s3_bucket.mybucket]


}
resource "aws_s3_bucket" "mybucket"{
    bucket = "awserdtfyuiiojgfdskdflguhoxfgdfg"
    
    tags = {
        Name = "mybucketasdfghjgfdsswertyuio"
        Environment = "Dev"
    }
}
