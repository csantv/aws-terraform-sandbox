variable "vpc_name" {
  description = "Name of the vpc"
  type        = string
  default     = "sandbox"
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block of the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "az_count" {
  description = "Number of availability zones to use"
  type        = number
  default     = 3
}

variable "enable_nat_gw" {
  type    = bool
  default = false
}

variable "enable_fck_nat" {
  type    = bool
  default = false
}