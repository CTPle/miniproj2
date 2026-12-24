# 1) ALB SG: 인터넷에서 80번 허용
resource "aws_security_group" "albSG" {
  name        = "${var.name}-alb-sg"
  description = "Allow HTTP from internet"
  vpc_id      = aws_vpc.myVPC.id
  tags        = { Name = "${var.name}-alb-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "alb_in_80" {
  security_group_id = aws_security_group.albSG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "alb_out_all" {
  security_group_id = aws_security_group.albSG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# 2) WEB SG: ALB에서 오는 80번만 허용
resource "aws_security_group" "webSG" {
  name        = "${var.name}-web-sg"
  description = "Allow HTTP from ALB only"
  vpc_id      = aws_vpc.myVPC.id
  tags        = { Name = "${var.name}-web-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "web_in_80" {
  security_group_id            = aws_security_group.webSG.id
  referenced_security_group_id = aws_security_group.albSG.id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "web_out_all" {
  security_group_id = aws_security_group.webSG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# 3) DB SG: WEB에서 오는 3306번만 허용
resource "aws_security_group" "dbSG" {
  name        = "${var.name}-db-sg"
  description = "Allow MySQL from WEB only"
  vpc_id      = aws_vpc.myVPC.id
  tags        = { Name = "${var.name}-db-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "db_in_3306" {
  security_group_id            = aws_security_group.dbSG.id
  referenced_security_group_id = aws_security_group.webSG.id
  from_port                    = 3306
  to_port                      = 3306
  ip_protocol                  = "tcp"
}
