output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.myVPC.id
}

output "public_subnet_ids" {
  description = "Public Subnet ID 2개"
  value       = aws_subnet.myPubSN[*].id

  # 인터넷 경로가 연결된 뒤에 EC2를 만들도록 순서를 지정
  depends_on = [aws_route_table_association.myPubRTassoc]
}

output "private_subnet_ids" {
  description = "Private Subnet ID 2개"
  value       = aws_subnet.myPriSN[*].id
}

output "availability_zones" {
  description = "서브넷을 만든 가용 영역 2개"
  value       = slice(data.aws_availability_zones.available.names, 0, 2)
}
