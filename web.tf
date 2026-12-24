# 1) ALB: 두 Public Subnet에 걸쳐 배치
resource "aws_lb" "myALB" {
  name               = "${var.name}-alb"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.albSG.id]
  subnets            = aws_subnet.myPubSN[*].id
}

# 2) Target Group: health.html로 EC2 상태 확인
resource "aws_lb_target_group" "myTG" {
  name     = "${var.name}-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.myVPC.id

  health_check {
    path                = "/health.html"
    matcher             = "200"
    interval            = 15
    healthy_threshold   = 2
    unhealthy_threshold = 3
  }
}

# 3) Listener: ALB의 80번 요청을 Target Group으로 전달
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.myALB.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.myTG.arn
  }
}

# 4) AMI: 최신 Amazon Linux 2023
data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["137112412989"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }
}

# 5) Launch Template: ASG가 만들 EC2의 설계도
resource "aws_launch_template" "myLT" {
  name_prefix            = "${var.name}-"
  image_id               = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.webSG.id]

  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    db_writer = aws_rds_cluster.myDB.endpoint
    db_reader = aws_rds_cluster.myDB.reader_endpoint
    db_name   = var.db_name
    db_user   = var.db_username
    db_pass   = random_password.db.result
  }))

  tag_specifications {
    resource_type = "instance"
    tags          = { Name = "${var.name}-web" }
  }
}

# 6) ASG: EC2 2대를 두 가용 영역에 유지
resource "aws_autoscaling_group" "myASG" {
  name                      = "${var.name}-asg"
  min_size                  = 2
  desired_capacity          = 2
  max_size                  = 4
  vpc_zone_identifier       = aws_subnet.myPubSN[*].id
  target_group_arns         = [aws_lb_target_group.myTG.arn]
  health_check_type         = "ELB"
  health_check_grace_period = 300

  launch_template {
    id      = aws_launch_template.myLT.id
    version = aws_launch_template.myLT.latest_version
  }

  # EC2가 켜질 때 패키지를 받을 수 있도록 인터넷 경로를 먼저 만듦
  depends_on = [aws_route_table_association.myPubRTassoc]
}
