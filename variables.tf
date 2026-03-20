variable "vpc_cidr" {
  description = "CIDR block for the bedrock VPC"
  default     = "10.0.0.0/16"
}

variable "aws_region" {
  default = "ap-southeast-2"
}