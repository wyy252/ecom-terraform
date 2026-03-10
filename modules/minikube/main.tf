resource "terraform_data" "minikube_info" {
  input = {
    environment      = var.environment
    minikube_profile = var.minikube_profile
  }

  provisioner "local-exec" {
    command = "echo Minikube profile ${var.minikube_profile} is prepared for ${var.environment}"
  }
}