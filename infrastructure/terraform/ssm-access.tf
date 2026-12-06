# IAM role for SSM access and roles works on policy we will attach policy to it see below
resource "aws_iam_role" "ssm_ec2_role" {

  name = "shopping-ssm-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com" //ec2 service will use this
      }
      Action = "sts:AssumeRole"
    }]
  })
}


# Allow EC2 to communicate with Systems Manager
resource "aws_iam_role_policy_attachment" "ssm_ec2_policy" {
  role       = aws_iam_role.ssm_ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Instance profile means SSM
resource "aws_iam_instance_profile" "ssm_ec2_profile" {
  name = "shopping-ssm-ec2-profile"
  role = aws_iam_role.ssm_ec2_role.name
}

resource "aws_security_group" "ssm_ec2_sg" {
  name        = "shopping-ssm-ec2-sg"
  description = "Security group for private SSM access EC2"
  vpc_id      = aws_vpc.shopping_vpc.id

  # No inbound rules required outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "shopping-ssm-ec2-sg"
  }
}

//os for our ec2
//Good question! In Terraform, data is used to read information about something that already exists, whereas resource is used to create and manage infrastructure.
data "aws_ssm_parameter" "amazon_linux_2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

//real aws ec2 instance with instance type
resource "aws_instance" "ssm_access" {
  ami                         = data.aws_ssm_parameter.amazon_linux_2023_ami.value
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.private_subnet.id
  vpc_security_group_ids      = [aws_security_group.ssm_ec2_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ssm_ec2_profile.name
  associate_public_ip_address = false
  tags = {
    Name = "shopping-ssm-access"
  }
}


# Allow SSM EC2 instance to connect to RDS MySQL this is the second approach to separately do this without changing existing resource
resource "aws_vpc_security_group_ingress_rule" "rds_from_ssm_ec2" {
  ip_protocol                  = "tcp"
  security_group_id            = aws_security_group.rds_sg.id
  referenced_security_group_id = aws_security_group.ssm_ec2_sg.id
  from_port                    = 3306
  to_port                      = 3306
  description                  = "Allow MySQL access from temporary SSM EC2"
}