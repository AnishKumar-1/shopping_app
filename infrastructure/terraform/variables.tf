variable "vpc_name" {
  description = "Name of VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "IP Address range of our VPC"
  type        = string
}

variable "db_password" {
  description = "Master password for Shopping MySQL database"
  type        = string
  sensitive   = true
}