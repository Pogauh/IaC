variable "image_name" {
  description = "Nom de l'image Docker à utiliser"
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Nom du conteneur Docker"
  type        = string
  default     = "mon_serveur_web"
}

variable "container_client_name" {
  description = "Nom du conteneur client Docker"
  type        = string
  default     = "mon_client"
}

variable "external_port" {
  description = "Port exposé sur la machine hôte"
  type        = number
  default     = 8080
}

variable "internal_port" {
  description = "Port sur lequel l'application écoute dans le conteneur"
  type        = number
  default     = 80
}

variable "network" {
  description = "Port sur lequel l'application écoute dans le conteneur"
  type        = string
  default     = "my_app_network"
}