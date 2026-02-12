resource "aws_security_group" "banking_sg" {
  name        = "banking-sg"
  description = "Security group for banking + monitoring EC2"

  # SSH
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_public_ip]
  }

  # React → PUBLIC
  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Spring Boot
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = [var.my_public_ip]
  }

  # Prometheus
  ingress {
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = [var.my_public_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol   = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
}
resource "aws_security_group" "ml1_sg" {
  name = "ml-model-1-sg"

  ingress {
    from_port       = 8000
    to_port         = 8000
    protocol        = "tcp"
    security_groups = [aws_security_group.banking_sg.id]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    ="-1"
cidr_blocks = ["0.0.0.0/0"]
}
}
resource "aws_security_group" "ml2_sg" {
  name = "ml-model-2-sg"

  ingress {
    from_port       = 8001
    to_port         = 8001
    protocol        = "tcp"
    security_groups = [aws_security_group.banking_sg.id]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    ="-1"
cidr_blocks = ["0.0.0.0/0"]
}
}


