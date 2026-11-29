resource "aws_ecs_cluster" "shopping_cluster" {
  name = "shopping-cluster"

  tags = {
    Name      = "shopping-product-cluster"
    ManagedBy = "Terraform"
  }
}
