output "alb_dns_name" {
  description = "ALB 주소"
  value       = aws_lb.myALB.dns_name
}
