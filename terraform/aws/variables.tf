variable "aws_profile" {
  type    = string
  default = "autocloud"
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "ssh_cidr" {
  description = "Your public IPv4 address with /32"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
    error_message = "Use your public IPv4 address with /32."
  }
}

variable "public_key_path" {
  type    = string
  default = "~/.ssh/opspulse-cloud.pub"
}
