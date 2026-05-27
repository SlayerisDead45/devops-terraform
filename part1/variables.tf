variable "region" {
  default = "eu-north-1"
}

variable "ami_id" {
  default = "ami-0091cd6b3092799e9"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  description = "Your EC2 key pair name"
}

variable "mongo_uri" {
  description = "MongoDB Atlas connection string"
  sensitive   = true
}