resource "aws_instance" "lab_ec2" {
  count         = 2
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "lab5-vm-${count.index + 1}"
  }
}

resource "local_file" "inventory" {
  filename = var.inventory_filename

  content = <<-EOF
  [ALL]
  %{ for i in aws_instance.lab_ec2 ~}
  ${i.public_ip} ansible_ssh_user=ubuntu
  %{ endfor ~}
  EOF
}
