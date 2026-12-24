output "alb_sg_id" {
  description = "ALB 보안 그룹 ID"
  value       = aws_security_group.albSG.id
}

output "web_sg_id" {
  description = "WEB 보안 그룹 ID"
  value       = aws_security_group.webSG.id
}

output "db_sg_id" {
  description = "DB 보안 그룹 ID"
  value       = aws_security_group.dbSG.id
}
