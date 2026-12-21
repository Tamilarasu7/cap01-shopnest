output "ecr_repository_url" { value = aws_ecr_repository.app.repository_url }
output "alb_url" { value = var.certificate_arn == "" ? "http://${aws_lb.app.dns_name}" : "https://${aws_lb.app.dns_name}" }
output "ecs_cluster" { value = aws_ecs_cluster.app.name }
output "ecs_service" { value = aws_ecs_service.app.name }
output "github_deploy_role_arn" { value = aws_iam_role.github_deploy.arn }
output "signing_bucket" { value = aws_s3_bucket.signing.bucket }
output "kms_key_arn" { value = aws_kms_key.signing.arn }
