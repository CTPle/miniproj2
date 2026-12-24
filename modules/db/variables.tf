variable "name" {
  description = "이름 태그 앞에 붙일 이름"
  type        = string
}

variable "subnet_ids" {
  description = "DB를 둘 Private Subnet ID 2개"
  type        = list(string)
}

variable "availability_zones" {
  description = "DB를 둘 가용 영역 2개"
  type        = list(string)
}

variable "security_group_id" {
  description = "DB 보안 그룹 ID"
  type        = string
}

variable "instance_class" {
  description = "Aurora MySQL 인스턴스 유형"
  type        = string
}

variable "db_name" {
  description = "처음에 만들 데이터베이스 이름"
  type        = string
}

variable "db_username" {
  description = "DB 관리자 이름"
  type        = string
}
