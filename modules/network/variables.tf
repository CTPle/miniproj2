variable "name" {
  description = "이름 태그 앞에 붙일 이름"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
}

variable "public_cidrs" {
  description = "Public Subnet CIDR 2개"
  type        = list(string)
}

variable "private_cidrs" {
  description = "Private Subnet CIDR 2개"
  type        = list(string)
}
