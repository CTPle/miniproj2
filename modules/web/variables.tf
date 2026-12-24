variable "name" {
  description = "이름 태그 앞에 붙일 이름"
  type        = string
}

variable "vpc_id" {
  description = "Target Group을 만들 VPC ID"
  type        = string
}

variable "subnet_ids" {
  description = "ALB와 EC2를 둘 Public Subnet ID 2개"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "ALB 보안 그룹 ID"
  type        = string
}

variable "web_sg_id" {
  description = "WEB 보안 그룹 ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 인스턴스 유형"
  type        = string
}

variable "db_writer" {
  description = "DB 쓰기용 주소"
  type        = string
}

variable "db_reader" {
  description = "DB 읽기용 주소"
  type        = string
}

variable "db_name" {
  description = "데이터베이스 이름"
  type        = string
}

variable "db_username" {
  description = "DB 관리자 이름"
  type        = string
}

variable "db_password" {
  description = "DB 암호"
  type        = string
  sensitive   = true
}
