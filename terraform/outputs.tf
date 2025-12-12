output "alb_dns_name" {
  description = "ALB DNS name (http)"
  value       = aws_lb.alb.dns_name
}

output "ecs_cluster" {
  value = aws_ecs_cluster.this.name
}
