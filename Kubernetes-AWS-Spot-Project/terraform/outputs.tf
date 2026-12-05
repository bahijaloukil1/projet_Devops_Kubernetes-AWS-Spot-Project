
output "vpc_id" {
  description = "ID du VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID du subnet public"
  value       = aws_subnet.public.id
}

output "master_instance_id" {
  description = "ID de l'instance Master"
  value       = aws_instance.master.id
}

output "master_public_ip" {
  description = "Adresse IP publique du Master"
  value       = aws_instance.master.public_ip
}

output "master_private_ip" {
  description = "Adresse IP privee du Master"
  value       = aws_instance.master.private_ip
}

output "workers_instance_ids" {
  description = "IDs des deux Workers"
  value       = aws_instance.workers[*].id
}

output "workers_public_ips" {
  description = "Adresses IP publiques des Workers"
  value       = aws_instance.workers[*].public_ip
}

output "workers_private_ips" {
  description = "Adresses IP privees des Workers"
  value       = aws_instance.workers[*].private_ip
}
