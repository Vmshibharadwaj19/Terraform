terraform{
    backend "s3" {
        bucket = "terraform-state-bucket-my-project"
        key    = "dev/terraform.tfstate"
        region = "ap-southeast-2"
        encrypt = true
    }
}