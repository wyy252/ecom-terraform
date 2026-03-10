terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

resource "docker_image" "postgres" {
  name = "postgres:16-alpine"
}

resource "docker_volume" "postgres_data" {
  name = "${var.project_name}-${var.environment}-postgres-data"
}

resource "docker_container" "postgres" {
  name  = "${var.project_name}-${var.environment}-postgres"
  image = docker_image.postgres.image_id

  ports {
    internal = 5432
    external = var.postgres_host_port
  }

  env = [
    "POSTGRES_DB=ecommerce",
    "POSTGRES_USER=postgres",
    "POSTGRES_PASSWORD=postgres"
  ]

  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }
}