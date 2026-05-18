locals {
  name = "${var.project_name}-${var.environment}"
}
module "vpc" {
  source = "../../modules/vpc"

  name       = local.name
  cidr_block = "10.0.0.0/16"

  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

  azs = ["eu-west-1a", "eu-west-1b"]
}

module "alb" {
  source = "../../modules/alb"
  domain_name = var.domain_name
  private_subnets = module.vpc.private_subnets
  hosted_zone_id = module.route53.hosted_zone_id
  name           = local.name
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
}


module "ec2" {
  source = "../../modules/ec2"

  name            = local.name
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets

  ami = "ami-0c02fb55956c7d316" # Amazon Linux (update per region)

  alb_sg = module.security_groups.alb_sg_id
}
module "autoscaling" {
  source = "../../modules/autoscaling"

  name            = local.name
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets

  ami = "ami-xxxx"
alb_sg = module.security_groups.alb_sg_id
  target_group_arn = module.alb.target_group_arn

  instance_profile = module.iam.instance_profile
}
module "rds" {
  source = "../../modules/rds"

  name = local.name

  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets

  username = "admin"
  password = random_password.db.result
}
resource "random_password" "db" {
  length  = 20
  special = true
  override_special = "!#$%&*()-_=+[]{}<>?"
}

module "secrets" {
  source = "../../modules/secrets-manager"

  name = local.name

  db_username = "admin"
  db_password = random_password.db.result

  db_endpoint = module.rds.endpoint
  db_name     = "appdb"
}
module "iam" {
  source = "../../modules/iam"

  name       = local.name
  secret_arn = module.secrets.secret_arn
}


module "monitoring" {
  source = "../../modules/monitoring"
   
  name = local.name

  asg_name          = module.autoscaling.asg_name
  alb_name          = module.alb.alb_dns_name
  target_group_name = module.alb.target_group_arn
  sns_topic_arn     = module.sns.sns_topic_arn
}

module "sns" {
  source = "../../modules/sns"

  name = local.name

  asg_name          = module.autoscaling.asg_name


  sns_topic_arn = module.sns.sns_topic_arn
  email         = "${var.email}"
}

module "security_groups" {
  source = "../../modules/security-groups"
  vpc_id = module.vpc.vpc_id
  name = local.name

  
}


module "route53" {
  source = "../../modules/route53"

  alb_zone_id  = module.alb.alb_zone_id
  alb_dns_name = module.alb.alb_dns_name

  
  domain_name  = var.domain_name
}