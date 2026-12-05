
variable "aws_region" {
  description = "Region AWS du projet"
  type        = string
  default     = "eu-west-3"
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
  default     = "kubernetes-spot"
}

variable "vpc_cidr" {
  description = "Plage IP du VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Plage IP du subnet public"
  type        = string
  default     = "10.0.1.0/24"
}

variable "master_instance_type" {
  description = "Type de machine du Master"
  type        = string
  default     = "t3.small"
}

variable "worker_instance_type" {
  description = "Type de machine des Workers"
  type        = string
  default     = "t3.small"
}

variable "my_ip" {
  description = "Adresse IP publique autorisee pour SSH"
  type        = string
}

variable "key_name" {
  description = "Nom de la cle SSH AWS"
  type        = string
}
