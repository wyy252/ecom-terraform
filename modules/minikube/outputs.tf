output "minikube_profile" {
  value = var.minikube_profile
}

output "minikube_start_command" {
  value = "minikube start -p ${var.minikube_profile}"
}

output "kubectl_context" {
  value = var.minikube_profile
}