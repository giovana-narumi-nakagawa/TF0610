terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_container" "nginx_server" {
  name  = var.container_name
  image = "nginx:alpine"

  ports {
    internal = 80
    external = var.external_port
  }
}

resource "docker_container" "redis_server" {
  name  = var.redis_container_name
  image = "redis:alpine"

  ports {
    internal = 6379
    external = var.redis_external_port
  }
}