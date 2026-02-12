output "banking_ec2_ip" {
  value = aws_instance.banking_ec2.public_ip
}

output "ml1_ec2_ip" {
  value = aws_instance.ml1_ec2.public_ip
}

output "ml2_ec2_ip" {
  value = aws_instance.ml2_ec2.public_ip
}
