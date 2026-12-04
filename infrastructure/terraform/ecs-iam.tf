resource "aws_iam_role" "ecs_task_execution_role" {
  name = "shopping-ecs-task-execution-role"
  //We used jsonencode() because AWS expects the IAM trust policy in JSON format
  //The entire assume_role_policy document is called the Trust Policy.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    //This code is called an IAM Trust Policy. It defines who is allowed to assume (use) an IAM role.
    Statement = [
      {
        Effect = "Allow" //AWS policies support: Allow – permit an action. Deny – explicitly block an action.
        Principal = {
          Service = "ecs-tasks.amazonaws.com" //WHO is allowed to assume(use) this role? so here ecs-tasks
        }
        Action = "sts:AssumeRole" //Allow the trusted principal to request temporary credentials for this IAM role using AWS Security Token Service (STS).
        //"Allow ECS Tasks to take this role and use its permissions."
        //It does not mean ECS becomes an IAM user. It temporarily receives the role's permissions.
      }
    ]
  })

  tags = {
    ManagedBy = "Terraform"
  }
}


//Permissions policy
//We attach this AWS-managed policy:
//This gives ECS permission to perform the operations required for task execution, such as:
// Pulling Docker images from Amazon ECR.
// Sending container logs to CloudWatch
resource "aws_iam_role_policy_attachment" "ecs_task_execution_policy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
  role       = aws_iam_role.ecs_task_execution_role.name
}

//# Allow ECS to retrieve Product Service DB password
resource "aws_iam_role_policy" "ecs_read_db_password" {

  name = "ECSReadProductServiceDBPassword"
  role = aws_iam_role.ecs_task_execution_role.name

  policy = jsonencode(
    {
      Version = "2012-10-17"
      Statement = [
        {
          Effect = "Allow"
          Action = [
            "ssm:GetParameters"
          ]
          Resource = "arn:aws:ssm:ap-south-1:191261937195:parameter/shopping-app/product-service/DB_PASSWORD"
        }
      ]
    }
  )
}