output "alb_url" {
  description = "브라우저로 접속할 주소"
  value       = "http://${module.web.alb_dns_name}"
}

output "db_writer_endpoint" {
  description = "DB 쓰기용 주소"
  value       = module.db.writer_endpoint
}

output "db_reader_endpoint" {
  description = "DB 읽기용 주소"
  value       = module.db.reader_endpoint
}
