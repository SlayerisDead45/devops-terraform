provider "aws" {
  region = var.region
}

resource "aws_security_group" "app_sg" {
  name        = "app-sg"
  description = "Allow ports 3000 and 5000"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "app_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y docker.io docker-compose
    systemctl start docker
    systemctl enable docker

    cat <<'COMPOSE' > /home/ubuntu/docker-compose.yml
    version: '3'
    services:
      backend:
        image: slayer45/6thassignment-backend:latest
        ports:
          - "5000:5000"
        environment:
          - MONGO_URI=${var.mongo_uri}
      frontend:
        image: slayer45/6thassignment-frontend:latest
        ports:
          - "3000:3000"
        environment:
          - FLASK_URL=http://backend:5000
    COMPOSE

    cd /home/ubuntu
    docker-compose up -d
  EOF

  tags = {
    Name = "devops-single-ec2-terraform"
  }
}