variable "aws_region" {
  default = "ap-south-1"
}

# A NAT Instance AMI ID for your region — UPDATE THIS
variable "nat_ami" {
  default = "ami-0ce1f0c678b9a36c0" # Amazon Linux 2 (NAT capable)
}
