output "writer_endpoint" {
  description = "DB 쓰기용 주소"
  value       = aws_rds_cluster.myDB.endpoint
}

output "reader_endpoint" {
  description = "DB 읽기용 주소"
  value       = aws_rds_cluster.myDB.reader_endpoint
}

output "password" {
  description = "DB 암호 (화면에 표시되지 않음)"
  value       = random_password.db.result
  sensitive   = true
}
