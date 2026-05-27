variable "region" {
  default = "eu-north-1"
}

variable "mongo_uri" {
  description = "MongoDB Atlas connection string"
  sensitive   = true
}

variable "account_id" {
  default = "626212072108"
}