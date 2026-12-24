# 1) DB 암호: 코드에 적지 않고 자동으로 생성
resource "random_password" "db" {
  length  = 20
  special = false
}

# 2) DB를 배치할 Private Subnet 묶음
resource "aws_db_subnet_group" "myDBSubnet" {
  name       = "${var.name}-db-subnet"
  subnet_ids = aws_subnet.myPriSN[*].id
  tags       = { Name = "${var.name}-db-subnet" }
}

# 3) Aurora MySQL 클러스터
resource "aws_rds_cluster" "myDB" {
  cluster_identifier     = "${var.name}-db"
  engine                 = "aurora-mysql"
  database_name          = var.db_name
  master_username        = var.db_username
  master_password        = random_password.db.result
  db_subnet_group_name   = aws_db_subnet_group.myDBSubnet.name
  vpc_security_group_ids = [aws_security_group.dbSG.id]
  storage_encrypted      = true
  skip_final_snapshot    = true # 실습용: 삭제할 때 스냅샷을 남기지 않음
}

# 4) DB 인스턴스 x 2: 쓰기용 1대, 읽기용 1대
resource "aws_rds_cluster_instance" "myDB" {
  count               = 2
  identifier          = "${var.name}-db-${count.index + 1}"
  cluster_identifier  = aws_rds_cluster.myDB.id
  engine              = aws_rds_cluster.myDB.engine
  instance_class      = var.db_instance_class
  availability_zone   = data.aws_availability_zones.available.names[count.index]
  publicly_accessible = false
}
