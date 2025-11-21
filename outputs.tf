output "public_ips" {
  value = aws_instance.lab_ec2[*].public_ip
}
