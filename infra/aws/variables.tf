variable "aws_region" {
  type    = string
  default = "us-west-2"
}
variable "project_name" {
  type    = string
  default = "retail-portal"
}
variable "vpc_cidr" {
  type    = string
  default = "10.40.0.0/16"
}
variable "container_port" {
  type    = number
  default = 8080
}
variable "health_path" {
  type    = string
  default = "/health"
}
variable "image_tag" {
  type    = string
  default = "v1"
}
variable "desired_count" {
  type    = number
  default = 2
}
variable "github_owner" {
  type        = string
  description = "GitHub user or organization"
}
variable "github_repo" {
  type        = string
  description = "GitHub repository name"
}
variable "create_github_oidc_provider" {
  type        = bool
  default     = true
  description = "Set false if provider already exists in AWS account"
}
variable "existing_github_oidc_provider_arn" {
  type    = string
  default = ""
}
variable "certificate_arn" {
  type        = string
  default     = ""
  description = "Optional ACM certificate ARN for HTTPS listener"
}
