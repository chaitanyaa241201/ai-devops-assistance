provider "aws" {
  region = "us-east-1"
}

# Define the EC2 instance configuration
resource "aws_instance" "ec2_instance" {
  ami           = "ami-0c123456789012345"
  instance_type = "t3.micro"
  key_name      = "my-key-pair.pem"

  # Configure security group
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
}

# Define the S3 bucket configuration
resource "aws_s3_bucket" "s3_bucket" {
  bucket = "my-bucket-name"
}

# Define a security group allowing SSH access
resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
