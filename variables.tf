variable "region" {
  description = "작업 리전"
  type        = string
  default     = "us-east-2"
}

variable "name" {
  description = "이름 태그 앞에 붙일 이름"
  type        = string
  default     = "minipro2"
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_cidrs" {
  description = "Public Subnet CIDR 2개"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_cidrs" {
  description = "Private Subnet CIDR 2개"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "instance_type" {
  description = "WEB/WAS 인스턴스 유형"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_class" {
  description = "Aurora MySQL 인스턴스 유형"
  type        = string
  default     = "db.t3.medium"
}

variable "db_name" {
  description = "처음에 만들 데이터베이스 이름"
  type        = string
  default     = "webdb"
}

variable "db_username" {
  description = "DB 관리자 이름"
  type        = string
  default     = "admin"
}
