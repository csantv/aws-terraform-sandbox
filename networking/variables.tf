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

variable "nat_mode" {
  type     = string
  default  = "fck_nat"
  nullable = false

  validation {
    condition     = contains(["nat_gw", "fck_nat"], var.nat_mode)
    error_message = "Invalid value for NAT mode"
  }
}