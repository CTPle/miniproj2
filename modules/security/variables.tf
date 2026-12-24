variable "name" {
  description = "이름 태그 앞에 붙일 이름"
  type        = string
}

variable "vpc_id" {
  description = "보안 그룹을 만들 VPC ID"
  type        = string
}
