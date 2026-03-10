resource "terraform_data" "dev_env_info" {
  input = {
    environment          = var.environment
    namespace            = var.namespace
    frontend_port        = var.frontend_port
    product_service_port = var.product_service_port
    order_service_port   = var.order_service_port
  }

  provisioner "local-exec" {
    command = "echo Environment ${var.environment} uses namespace ${var.namespace}"
  }
}