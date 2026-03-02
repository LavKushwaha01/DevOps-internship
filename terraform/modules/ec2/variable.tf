variable "ami" {
  type = string
  default = "ami-053b0d53c279acc90"
}


variable "instance_type" {
  description = "Instance type for EC2"
  type        = string
  default     = "t2.micro"
}

variable "public_subnet_id" {
  description = "Public subnet ID for app instance"
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID for db instance"
  type        = string
}

variable "key_name" {
  description = "Key pair name for SSH access"
  type        = string
}


variable "db_sg_id" {
  description = "Security group ID for db instance"
  type        = string
}

variable "env" {
  description = "Environment name (dev or prod)"
  type        = string
}

variable "bastion_sg_id" {
  type = string
}