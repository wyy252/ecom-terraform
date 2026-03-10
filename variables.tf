variable "environment" {
  type = string
}

variable "project_name" {
  type    = string
  default = "ecom"
}

variable "dockerhub_username" {
  type = string
}

variable "jenkins_host_port" {
  type = number
}

variable "jenkins_agent_port" {
  type = number
}

variable "postgres_host_port" {
  type = number
}

variable "minikube_profile" {
  type = string
}

variable "namespace" {
  type = string
}

variable "frontend_port" {
  type = number
}

variable "product_service_port" {
  type = number
}

variable "order_service_port" {
  type = number
}