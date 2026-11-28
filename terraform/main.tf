terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_network" "opspulse" {
  name   = "opspulse-tf-network"
  driver = "bridge"
}

data "docker_image" "opspulse" {
  name = "opspulse-web:1.0"
}

resource "docker_container" "opspulse" {
  name  = "opspulse-terraform-web"
  image = data.docker_image.opspulse.id

  restart = "unless-stopped"
  memory  = 128

  ports {
    internal = 80
    external = 8086
    ip       = "127.0.0.1"
  }

  networks_advanced {
    name = docker_network.opspulse.name
  }
}

output "application_url" {
  value = "http://localhost:8086"
}

output "container_name" {
  value = docker_container.opspulse.name
}

output "network_name" {
  value = docker_network.opspulse.name
}
