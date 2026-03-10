terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

resource "docker_image" "jenkins" {
  name = "jenkins/jenkins:lts-jdk17"
}

resource "docker_volume" "jenkins_home" {
  name = "${var.project_name}-${var.environment}-jenkins-home"
}

resource "docker_container" "jenkins" {
  name  = "${var.project_name}-${var.environment}-jenkins"
  image = docker_image.jenkins.image_id

  ports {
    internal = 8080
    external = var.jenkins_host_port
  }

  ports {
    internal = 50000
    external = var.jenkins_agent_port
  }

  volumes {
    volume_name    = docker_volume.jenkins_home.name
    container_path = "/var/jenkins_home"
  }
}