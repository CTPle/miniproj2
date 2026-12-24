# 현재 리전에서 쓸 수 있는 가용 영역 목록
data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

# 1) VPC
resource "aws_vpc" "myVPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = { Name = "${var.name}-vpc" }
}

# 2) IGW: VPC와 인터넷을 연결
resource "aws_internet_gateway" "myIGW" {
  vpc_id = aws_vpc.myVPC.id
  tags   = { Name = "${var.name}-igw" }
}

# 3) Public Subnet x 2: 서로 다른 가용 영역, ALB와 EC2를 배치
resource "aws_subnet" "myPubSN" {
  count                   = 2
  vpc_id                  = aws_vpc.myVPC.id
  cidr_block              = var.public_cidrs[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true
  tags                    = { Name = "${var.name}-public-${count.index + 1}" }
}

# 4) Private Subnet x 2: 서로 다른 가용 영역, DB를 배치
resource "aws_subnet" "myPriSN" {
  count             = 2
  vpc_id            = aws_vpc.myVPC.id
  cidr_block        = var.private_cidrs[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]
  tags              = { Name = "${var.name}-private-${count.index + 1}" }
}

# 5) Public Routing Table: 외부로 가는 트래픽을 IGW로 보냄
resource "aws_route_table" "myPubRT" {
  vpc_id = aws_vpc.myVPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myIGW.id
  }

  tags = { Name = "${var.name}-public-rt" }
}

resource "aws_route_table_association" "myPubRTassoc" {
  count          = 2
  subnet_id      = aws_subnet.myPubSN[count.index].id
  route_table_id = aws_route_table.myPubRT.id
}

# 6) Private Routing Table: 인터넷 경로 없음 (VPC 내부 통신만 가능)
resource "aws_route_table" "myPriRT" {
  vpc_id = aws_vpc.myVPC.id
  tags   = { Name = "${var.name}-private-rt" }
}

resource "aws_route_table_association" "myPriRTassoc" {
  count          = 2
  subnet_id      = aws_subnet.myPriSN[count.index].id
  route_table_id = aws_route_table.myPriRT.id
}
