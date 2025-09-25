terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  # Windows (PowerShell) way:
  host = "npipe:////./pipe/docker_engine"
  # If you run inside WSL2, use this instead:
  # host = "unix:///var/run/docker.sock"
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = "nginx_demo"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8080
  }
}
