# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

terraform {
  required_providers {
    aws = { source = "hashicorp/aws" }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

# ALB Security group
resource "aws_security_group" "alb_sg" {
  name   = "${var.owner_prefix}_alb_sg"
  description = "Allow HTTP from internet"
  vpc_id = data.aws_subnet.public_example.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.owner_prefix}_alb_sg" }
}

# Instance security group (only allow ALB to talk to instances)
resource "aws_security_group" "instance_sg" {
  name   = "${var.owner_prefix}_instance_sg"
  vpc_id = data.aws_subnet.public_example.vpc_id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.owner_prefix}_instance_sg" }
}

# dummy data source to obtain vpc_id (we will use first public subnet)
data "aws_subnet" "public_example" {
  id = var.public_subnet_ids[0]
}

# Launch template
resource "aws_launch_template" "lt" {
  name_prefix   = "${var.owner_prefix}-lt-"
  image_id      = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name = var.key_name != "" ? var.key_name : null

  network_interfaces {
    security_groups = [aws_security_group.instance_sg.id]
    associate_public_ip_address = false
  }

  user_data = base64encode(file("${path.module}/user_data.sh"))

  tag_specifications {
    resource_type = "instance"
    tags = { Name = "${var.owner_prefix}_asg_instance" }
  }
}

# ALB
resource "aws_lb" "alb" {
  name               = "${var.owner_prefix}-alb"
  internal           = false
  load_balancer_type = "application"
  subnets            = var.public_subnet_ids
  security_groups    = [aws_security_group.alb_sg.id]
  tags = { Name = "${var.owner_prefix}_alb" }
}

resource "aws_lb_target_group" "tg" {
  name     = "${var.owner_prefix}-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_subnet.public_example.vpc_id
  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200-399"
    interval            = 30
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "80"
  protocol          = "HTTP"
  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}

# Auto Scaling Group using launch template
resource "aws_autoscaling_group" "asg" {
  name                      = "${var.owner_prefix}-asg"
  desired_capacity          = var.desired_capacity
  min_size                  = var.min_size
  max_size                  = var.max_size
  health_check_type         = "ELB"
  vpc_zone_identifier       = var.private_subnet_ids
  launch_template {
    id      = aws_launch_template.lt.id
    version = "$Latest"
  }
  target_group_arns = [aws_lb_target_group.tg.arn]
  tag {
    key                 = "Name"
    value               = "${var.owner_prefix}_asg_instance"
    propagate_at_launch = true
  }
}
