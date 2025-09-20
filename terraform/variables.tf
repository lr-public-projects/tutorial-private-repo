variable "project_id" {
  description = "The GCP project ID where resources will be created."
  type        = string
}

variable "location" {
  description = "The GCP location for the resources."
  type        = string
  default     = "us-central1"
}

variable "py_repo_name" {
  description = "Shared library repository"
  type        = string
  default     = "shared-libs-repo"
}

variable "docker_repo_name" {
  description = "Docker repository"
  type        = string
  default     = "docker-repo"
}

variable "terraform_bucket" {
  description = "The GCS bucket to store Terraform state and function source code."
  type        = string
}