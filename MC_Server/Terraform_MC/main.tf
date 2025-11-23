terraform {
    cloud { 
            organization = "Fiesta_Vitural_Workspace" 
    workspaces { 
            name = "minecraft-server" 
        }
    }

    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "6.21.0"
        }
    }
}

provider "aws" {
  region = "ap-southeast-1"
}

resource "aws_instance" "myserver" {
    ami                    = "ami-0827b3068f1548bf6" 
    instance_type          = "t3.small"

    subnet_id = "subnet-0f14435c6e0ad8785"

    vpc_security_group_ids = [aws_security_group.minecraft.id]

    associate_public_ip_address = true

    key_name = "minecraft"

    tags = {
        Name = "minecraft-server"
    }
}

resource "aws_security_group" "minecraft" {
  name        = "minecraft"
  description = "SG for Minecraft server"
  vpc_id      = "vpc-01520c94afcc71ea7"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Minecraft"
    from_port   = 25565
    to_port     = 25565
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
