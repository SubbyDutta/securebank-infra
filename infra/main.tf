resource "aws_instance" "banking_ec2" {
  ami           = "ami-053b0d53c279acc90"
  instance_type = var.instance_type
  key_name      = var.banking_key_name

  vpc_security_group_ids = [aws_security_group.banking_sg.id]

  tags = {
    Name = "banking-ec2"
  }
}
resource "aws_instance" "ml1_ec2" {
  ami           = "ami-053b0d53c279acc90"
  instance_type = var.instance_type
  key_name      = var.ml_key_name

  vpc_security_group_ids = [aws_security_group.ml1_sg.id]

  tags = {
    Name = "ml-model-1"
  }
}

resource "aws_instance" "ml2_ec2" {
  ami           = "ami-053b0d53c279acc90"
  instance_type = var.instance_type
  key_name      = var.ml_key_name

  vpc_security_group_ids = [aws_security_group.ml2_sg.id]

  tags = {
    Name = "ml-model-2"
  }
}
resource "aws_eip" "banking_eip" {
  lifecycle { prevent_destroy = true }
}

resource "aws_eip" "ml1_eip" {
  lifecycle { prevent_destroy = true }
}

resource "aws_eip" "ml2_eip" {
  lifecycle { prevent_destroy = true }
}
resource "aws_eip_association" "banking_assoc" {
  instance_id   = aws_instance.banking_ec2.id
  allocation_id = aws_eip.banking_eip.id
}

resource "aws_eip_association" "ml1_assoc" {
  instance_id   = aws_instance.ml1_ec2.id
  allocation_id = aws_eip.ml1_eip.id
}

resource "aws_eip_association" "ml2_assoc" {
  instance_id   = aws_instance.ml2_ec2.id
  allocation_id = aws_eip.ml2_eip.id
}
