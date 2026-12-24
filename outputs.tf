output "alb_url" {
  description = "브라우저로 접속할 주소"
  value       = "http://${aws_lb.myALB.dns_name}"
}

output "db_writer_endpoint" {
  description = "DB 쓰기용 주소"
  value       = aws_rds_cluster.myDB.endpoint
}

output "db_reader_endpoint" {
  description = "DB 읽기용 주소"
  value       = aws_rds_cluster.myDB.reader_endpoint
}
