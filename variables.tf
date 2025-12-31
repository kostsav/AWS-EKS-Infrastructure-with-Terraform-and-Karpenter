variable "region" {
  type    = string
  default = "eu-west-2"
}

variable "availability_zones" {
  type        = list(string)
  description = "Availability zones to use in this region"
  default     = ["eu-west-2a", "eu-west-2b", "eu-west-2c"]
}

variable "cluster_name" {
  type    = string
  default = "preprod"
}

variable "vpc_cidr" {
  type    = string
  default = "172.25.0.0/16"
}

variable "public_subnets" {
  type        = list(string)
  description = "Public subnet CIDRs (one per AZ)"
  default = [
    "172.25.0.0/19",
    "172.25.64.0/19",
    "172.25.128.0/19",
  ]
}

variable "private_subnets" {
  type        = list(string)
  description = "Private subnet CIDRs (one per AZ)"
  default = [
    "172.25.32.0/19",
    "172.25.96.0/19",
    "172.25.160.0/19",
  ]
}

variable "cluster_version" {
  type    = string
  default = "1.34"
}
