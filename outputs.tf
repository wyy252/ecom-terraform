output "environment" {
  value = var.environment
}

output "terraform_workspace" {
  value = terraform.workspace
}

output "minikube_profile" {
  value = module.minikube.minikube_profile
}

output "minikube_start_command" {
  value = module.minikube.minikube_start_command
}

output "kubectl_context" {
  value = module.minikube.kubectl_context
}

output "jenkins_url" {
  value = module.jenkins.jenkins_url
}

output "postgres_endpoint" {
  value = module.postgres.postgres_endpoint
}

output "namespace" {
  value = module.dev_env.namespace
}

output "frontend_port" {
  value = module.dev_env.frontend_port
}

output "product_service_port" {
  value = module.dev_env.product_service_port
}

output "order_service_port" {
  value = module.dev_env.order_service_port
}

output "docker_registry" {
  value = "${var.dockerhub_username}/"
}