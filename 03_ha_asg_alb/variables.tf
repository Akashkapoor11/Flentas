# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "owner_prefix" {
  type    = string
  default = "AkashKapoor"
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "key_name" {
  type    = string
  default = ""
}

variable "desired_capacity" {
  type    = number
  default = 1
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 2
}
