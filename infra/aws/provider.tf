provider "aws" { region = var.aws_region }
data "aws_availability_zones" "available" { state = "available" }
data "aws_caller_identity" "current" {}
locals {
  name = var.project_name
  tags = { Project = var.project_name, ManagedBy = "Terraform" }
  azs  = slice(data.aws_availability_zones.available.names, 0, 2)
}
