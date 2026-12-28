resource "random_id" "rndm" {
    byte_length =  8
}

resource "aws_s3_bucket" "bkt" {
    bucket = "demo-bucket-${terraform.workspace}-${random_id.rndm.hex}"
}