variable "aws_region" {
  default = "ap-south-1"
}


variable "banking_key_name" {
  description = "banking"
}

variable "ml_key_name" {
  description = "MLMODEL"
}

variable "banking_ssh_key_path" {
  description = "C:\Users\XXXX\xxxx\fraud-detection"
}

variable "ml_ssh_key_path" {
  description = "C:\Users\XXXX\xxxx\Documents\ml-models"
}


variable "my_public_ip" {
  description = "49.37.xx.xxx/32"

}

variable "instance_type" {
  default = "t3.small"
}
