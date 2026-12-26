resource "aws_ecs_service" "product_service" {
  name            = "product-service"
  cluster         = aws_ecs_cluster.shopping_cluster.id
  task_definition = aws_ecs_task_definition.product_service.arn
  launch_type     = "FARGATE"
  desired_count   = 1
  network_configuration {
    subnets = [
      aws_subnet.private_subnet.id
    ]
    security_groups  = [aws_security_group.product_ecs_sg.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.product_tg.arn
    container_name   = "product-service"
    container_port   = 8081
  }
  health_check_grace_period_seconds = 60
  depends_on = [
    aws_lb_listener.alb_listener
  ]
  lifecycle {
    ignore_changes = [task_definition]
  }

  tags = {
    Name      = "product-service"
    ManagedBy = "Terraform"
  }
}
