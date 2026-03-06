output "nginx_container_id" {
  description = "L'ID unique du conteneur Docker généré par Terraform"
  value       = docker_container.nginx.id
}