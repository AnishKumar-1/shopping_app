resource "aws_ecs_task_definition" "product_service" {
  family                   = "product-service-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"

  cpu    = 256 //256 CPU units = 0.25 vCPU. 1024 CPU units = 1 vCPU.
  memory = 512 //This represents 512 MiB of RAM, approximately 0.5 GB.

  execution_role_arn = aws_iam_role.ecs_task_execution_role.arn

  container_definitions = jsonencode([
    {
      name      = "product-service"
      image = "${aws_ecr_repository.product_service.repository_url}:initial"
      essential = true

      portMappings = [
        {
          containerPort = 8081
          protocol      = "tcp"
        }
      ]
      # environment = [
      #   {
      #     name  = "DB_URL"
      #     value = "jdbc:mysql://${aws_db_instance.shopping_db.address}:${aws_db_instance.shopping_db.port}/${aws_db_instance.shopping_db.db_name}"
      #   },
      #   {
      #     name  = "DB_USERNAME"
      #     value = aws_db_instance.shopping_db.username
      #   },
      #   {
      #     name  = "SPRING_PROFILES_ACTIVE"
      #     value = "prod"
      #   }
      # ]

      # secrets = [
      #   {
      #     name      = "DB_PASSWORD"
      #     valueFrom = "arn:aws:ssm:ap-south-1:191261937195:parameter/shopping-app/product-service/DB_PASSWORD"
      #   }
      # ]


      logConfiguration = {
        logDriver = "awslogs"

        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.product_service.name
          "awslogs-region"        = "ap-south-1"
          "awslogs-stream-prefix" = "ecs/product-service"
        }
      }
    }
  ])

  tags = {
    Name      = "product-service-task"
    ManagedBy = "Terraform"
  }
}
