provider "aws" {
  region = var.aws_region # Variable region
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  vpc_security_group_ids = [module.vpc.default_security_group_id]

  subnet_id              = module.vpc.private_subnets[0]

  tags = {
    Name = var.instance_name
  }
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.19.0"

  name = "example-vpc"
  cidr = "10.0.0.0/16"

  azs             = ["eu-north-1a", "eu-north-1b", "eu-north-1c"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24"]

  enable_dns_hostnames    = true
}
terraform {
  backend "s3" {
    bucket         = "imperial-terraform-s3"    # ⬅️ CHANGE THIS
    key            = "state/terraform.tfstate"             # (Optional) You can usually keep this
    region         = "eu-north-1"                           # ⬅️ CHANGE THIS
    encrypt        = true
    dynamodb_table = "ImperialDB"          # ⬅️ CHANGE THIS
  }
}
locals {
  environment = terraform.workspace

  common_tags = {
    Project     = "MultiEnvDemo"
    Environment = local.environment
    ManagedBy   = "Terraform"
  }

  instance_name = "${local.environment}-web"
}
