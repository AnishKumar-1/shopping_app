resource "aws_security_group" "product_ecs_sg" {
  name        = "product-ecs-sg"
  description = "Allow Product Service traffic only from ALB"
  vpc_id      = aws_vpc.shopping_vpc.id

  //inbound rule from the internet if anyone access
  ingress {
    description = "Allow traffic from ALB"
    from_port   = 8081
    to_port     = 8081
    protocol    = "tcp"
    //Only allow traffic on port 8081 when it originates from a resource using the ALB security group.
    security_groups = [aws_security_group.alb_sg.id] //
  }

  //outbound rules to access external resources if my services required it

  # Allow ECS tasks to access ECR and other outbound destinations
  egress {
    description = "Allow all outbound IPv4 traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "product-ecs-sg"
    ManagedBy = "Terraform"
  }
}
