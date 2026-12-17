module "s3_bucket" {
  source = "github.com/Vmshibharadwaj19/terraform-aws-s3-bucket.git"

  bucket = "my-s3-bucketsdfghjklzxcvbnmsdfghjk"
  acl    = "private"

  control_object_ownership = true
  object_ownership         = "ObjectWriter"

  versioning = {
    enabled = true
  }
}