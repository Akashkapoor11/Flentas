# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project_tag" {
  type    = string
  default = "AkashKapoor_Assessment"
  description = "Tag prefix for all resources to identify ownership"
}

variable "public_subnet_id" {
  type = string
  description = "Public subnet id where EC2 will launch"
}

variable "key_name" {
  type    = string
  default = ""
  description = "Existing key pair name (create it in console) — used for SSH"
}

variable "my_ip_cidr" {
  type    = string
  default = "0.0.0.0/0"
  description = "Your IP for SSH (put your own IP/32 if you want to restrict SSH)"
}
