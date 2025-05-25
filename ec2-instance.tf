resource "aws_instance" "jenkins_instance" {
  ami                    = var.ami_id
  instance_type          = var.ec2_instance_type
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.jenkins_security_group.id]
  availability_zone      = var.availability_zone

  user_data = base64encode(<<-EOF
    #!/bin/bash
    sudo certbot --nginx -d ${var.domain_name} --email ${var.lets_encrypt_email} --agree-tos --non-interactive --staging
  EOF
  )

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "${var.vpc_name}-jenkins-instance"
    Type = "Jenkins"
  }
}