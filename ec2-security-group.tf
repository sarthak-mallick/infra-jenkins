resource "aws_security_group" "jenkins_security_group" {
  name        = "jenkins-security-group"
  description = "jenkins EC2 instance security group"
  vpc_id      = aws_vpc.test_vpc.id

  ingress {
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    to_port     = 443
    description = "HTTPS access for domain"
  }

  ingress {
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    description = "HTTP for SSL certificate validation only"
  }

  ingress {
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    to_port     = 22
    description = "SSH access"
  }

  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    description = "Outgoing access"
  }
}