terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.5.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "private_network" {
  name = "network"
}

resource "docker_image" "nginx" {
  name         = var.image_name
  keep_locally = false
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = var.container_name

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  networks_advanced {
    name = docker_network.private_network.name
  }
}
//-----

resource "docker_image" "curl" {
  name = "appropriate/curl"
}

resource "docker_container" "client" {
  name  = var.container_client_name
  image = docker_image.curl.image_id

  command = [
    "sh",
    "-c",
    "curl http://nginx:80 && sleep 3600"
  ]

  networks_advanced {
    name = docker_network.private_network.name
  }

  depends_on = [
    docker_container.nginx
  ]
}
