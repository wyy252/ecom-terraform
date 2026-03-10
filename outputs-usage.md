# Retrieving Terraform Outputs for Pipeline Configuration

## Terraform outputs can be retrieved with:

terraform output

## To read a specific value:

terraform output jenkins_url
terraform output postgres_endpoint
terraform output minikube_profile
terraform output docker_registry

## These outputs can be used by Jenkins pipelines to read:

local Jenkins endpoint

PostgreSQL endpoint

Minikube profile/context

Docker registry namespace