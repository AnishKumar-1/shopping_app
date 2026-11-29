//db subnets
resource "aws_db_subnet_group" "shopping_db_subnet_group" {
  name = "shopping-db-subnet-group"
  subnet_ids = [
    aws_subnet.private_subnet.id,
    aws_subnet.private_subnet_2.id
  ]
  tags = {
    Name = "shopping-db-subnet-group"
  }
}

//rds security group
resource "aws_security_group" "rds_sg" {
  name        = "shopping-rds-sg"
  description = "Allow MySQL access from Product Service"
  vpc_id      = aws_vpc.shopping_vpc.id

  ingress {
    description     = "MYSQL from product service"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.product_ecs_sg.id] //only this group allow to communicate and this belongs to product service
  }
  //allow outbound response to any
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "shopping-rds-sg"
  }

}

//real rds instance
resource "aws_db_instance" "shopping_db" {
  identifier              = "shopping-mysql-db"
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro" //small computing power ram and processer
  allocated_storage       = 20            //20 GB
  storage_type            = "gp3"         //gp3 means General Purpose SSD (Solid State Drive)
  db_name                 = "product_db"
  username                = "admin"
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.shopping_db_subnet_group.name
  vpc_security_group_ids  = [aws_security_group.rds_sg.id]
  publicly_accessible     = true
  multi_az                = false
  backup_retention_period = 0
  skip_final_snapshot     = true
  deletion_protection     = false
  tags = {
    Name = "shopping-mysql-db"
  }
}
