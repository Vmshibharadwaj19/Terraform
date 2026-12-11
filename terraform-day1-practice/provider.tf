//AKIAR2XKPGUNTUE4YTPL
//rCG7+/6hksw6S17wTXe9gEI5phsrh52lImAWan5w

terraform{
   required_providers{
      aws = {
         source = "hashicorp/aws"
         version = "< 6.46.0"
      }
   }

}
provider "aws"{
    region="ap-southeast-2"
}