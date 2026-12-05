
resource "aws_security_group" "kubernetes" {
  name        = "${var.project_name}-sg"
  description = "Security Group for Kubernetes cluster"
  vpc_id      = aws_vpc.main.id

  # SSH : acces depuis mon adresse IP uniquement
  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  # API Kubernetes
  ingress {
    description = "Kubernetes API"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  # K3s Flannel VXLAN
  ingress {
    description = "K3s Flannel VXLAN"
    from_port   = 8472
    to_port     = 8472
    protocol    = "udp"
    cidr_blocks = [var.vpc_cidr]
  }
  ingress {
  description = "NodePort todo-app"
  from_port   = 30080
  to_port     = 30080
  protocol    = "tcp"
  cidr_blocks = [var.my_ip]
}
ingress {
    description = "NodePort Prometheus"
    from_port   = 30090
    to_port     = 30090
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }
  ingress {
    description = "NodePort Grafana"
    from_port   = 30030
    to_port     = 30030
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  # Communication interne entre les machines
  ingress {
    description = "Internal VPC communication"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.vpc_cidr]
  }

  # Autoriser les sorties
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg"
  }
}
