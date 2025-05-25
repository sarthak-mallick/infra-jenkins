resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.test_vpc.id
  cidr_block        = var.public_cidr_range
  availability_zone = var.availability_zone
  tags = {
    Name = "${var.vpc_name}-public-subnet"
  }
}

resource "aws_eip_association" "jenkins_eip_assoc" {
  instance_id   = aws_instance.jenkins_instance.id
  allocation_id = var.eip_allocation_id
}
