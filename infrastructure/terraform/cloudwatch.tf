
resource "aws_cloudwatch_log_group" "product_service" {
  name              = "/ecs/product-service"
  retention_in_days = 1

  tags = {
    Name      = "product-service-logs"
    ManagedBy = "Terraform"
  }
}

