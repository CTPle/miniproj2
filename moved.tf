# 모듈로 나누기 전에 만든 리소스를 새 위치로 옮김 (다시 만들지 않음)

moved {
  from = aws_vpc.myVPC
  to   = module.network.aws_vpc.myVPC
}

moved {
  from = aws_internet_gateway.myIGW
  to   = module.network.aws_internet_gateway.myIGW
}

moved {
  from = aws_subnet.myPubSN
  to   = module.network.aws_subnet.myPubSN
}

moved {
  from = aws_subnet.myPriSN
  to   = module.network.aws_subnet.myPriSN
}

moved {
  from = aws_route_table.myPubRT
  to   = module.network.aws_route_table.myPubRT
}

moved {
  from = aws_route_table_association.myPubRTassoc
  to   = module.network.aws_route_table_association.myPubRTassoc
}

moved {
  from = aws_route_table.myPriRT
  to   = module.network.aws_route_table.myPriRT
}

moved {
  from = aws_route_table_association.myPriRTassoc
  to   = module.network.aws_route_table_association.myPriRTassoc
}

moved {
  from = aws_security_group.albSG
  to   = module.security.aws_security_group.albSG
}

moved {
  from = aws_vpc_security_group_ingress_rule.alb_in_80
  to   = module.security.aws_vpc_security_group_ingress_rule.alb_in_80
}

moved {
  from = aws_vpc_security_group_egress_rule.alb_out_all
  to   = module.security.aws_vpc_security_group_egress_rule.alb_out_all
}

moved {
  from = aws_security_group.webSG
  to   = module.security.aws_security_group.webSG
}

moved {
  from = aws_vpc_security_group_ingress_rule.web_in_80
  to   = module.security.aws_vpc_security_group_ingress_rule.web_in_80
}

moved {
  from = aws_vpc_security_group_egress_rule.web_out_all
  to   = module.security.aws_vpc_security_group_egress_rule.web_out_all
}

moved {
  from = aws_security_group.dbSG
  to   = module.security.aws_security_group.dbSG
}

moved {
  from = aws_vpc_security_group_ingress_rule.db_in_3306
  to   = module.security.aws_vpc_security_group_ingress_rule.db_in_3306
}

moved {
  from = random_password.db
  to   = module.db.random_password.db
}

moved {
  from = aws_db_subnet_group.myDBSubnet
  to   = module.db.aws_db_subnet_group.myDBSubnet
}

moved {
  from = aws_rds_cluster.myDB
  to   = module.db.aws_rds_cluster.myDB
}

moved {
  from = aws_rds_cluster_instance.myDB
  to   = module.db.aws_rds_cluster_instance.myDB
}

moved {
  from = aws_lb.myALB
  to   = module.web.aws_lb.myALB
}

moved {
  from = aws_lb_target_group.myTG
  to   = module.web.aws_lb_target_group.myTG
}

moved {
  from = aws_lb_listener.http
  to   = module.web.aws_lb_listener.http
}

moved {
  from = aws_launch_template.myLT
  to   = module.web.aws_launch_template.myLT
}

moved {
  from = aws_autoscaling_group.myASG
  to   = module.web.aws_autoscaling_group.myASG
}
