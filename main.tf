terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# 1) 네트워크: VPC, IGW, 서브넷 4개, 라우팅
module "network" {
  source = "./modules/network"

  name          = var.name
  vpc_cidr      = var.vpc_cidr
  public_cidrs  = var.public_cidrs
  private_cidrs = var.private_cidrs
}

# 2) 보안 그룹: ALB, WEB, DB
module "security" {
  source = "./modules/security"

  name   = var.name
  vpc_id = module.network.vpc_id
}

# 3) DB: Aurora MySQL 클러스터
module "db" {
  source = "./modules/db"

  name               = var.name
  subnet_ids         = module.network.private_subnet_ids
  availability_zones = module.network.availability_zones
  security_group_id  = module.security.db_sg_id
  instance_class     = var.db_instance_class
  db_name            = var.db_name
  db_username        = var.db_username
}

# 4) 웹: ALB, Target Group, ASG
module "web" {
  source = "./modules/web"

  name          = var.name
  vpc_id        = module.network.vpc_id
  subnet_ids    = module.network.public_subnet_ids
  alb_sg_id     = module.security.alb_sg_id
  web_sg_id     = module.security.web_sg_id
  instance_type = var.instance_type

  db_writer   = module.db.writer_endpoint
  db_reader   = module.db.reader_endpoint
  db_name     = var.db_name
  db_username = var.db_username
  db_password = module.db.password
}
