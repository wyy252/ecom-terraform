module "minikube" {
  source           = "./modules/minikube"
  environment      = var.environment
  minikube_profile = var.minikube_profile
}

module "postgres" {
  source             = "./modules/postgres"
  environment        = var.environment
  project_name       = var.project_name
  postgres_host_port = var.postgres_host_port
}

module "jenkins" {
  source            = "./modules/jenkins"
  environment       = var.environment
  project_name      = var.project_name
  jenkins_host_port = var.jenkins_host_port
  jenkins_agent_port = var.jenkins_agent_port
}

module "dev_env" {
  source               = "./modules/dev_env"
  environment          = var.environment
  namespace            = var.namespace
  frontend_port        = var.frontend_port
  product_service_port = var.product_service_port
  order_service_port   = var.order_service_port
}