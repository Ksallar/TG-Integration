variable "instance_name" {
  description = "Value of the EC2 instance's Name tag."
  type        = string
  default     = "zipla-zipla-cekirge"
}

variable "instance_type" {
  description = "The EC2 instance's type."
  type        = string
  default     = "t3.micro"
}
variable "aws_region" {
  description = "Default region in which assets are generated."
  type        = string
  default     = "eu-north-1"
}
