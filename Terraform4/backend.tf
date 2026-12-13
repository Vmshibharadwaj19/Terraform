terraform{
    backend "s3" {
        bucket = "terraform-state-bucket-my-project"
        key    = "terraform.tfstate"
        region = "ap-southeast-2"
    }
}