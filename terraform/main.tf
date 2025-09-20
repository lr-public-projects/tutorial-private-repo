provider "google" {
  project = var.project_id
  region  = var.location
}

resource "google_project_service" "artifactregistry" {
  service            = "artifactregistry.googleapis.com"
  disable_on_destroy = false
}

resource "google_artifact_registry_repository" "python_repo" {
  project       = var.project_id
  location      = var.location
  repository_id = var.py_repo_name
  description   = "Private PyPI for internal packages"
  format        = "PYTHON"

  depends_on = [google_project_service.artifactregistry]
}

resource "google_artifact_registry_repository" "cloud_run" {
  project       = var.project_id
  location      = var.location
  repository_id = var.docker_repo_name
  description   = "Docker Repo for Cloud Run services"
  format        = "DOCKER"

  depends_on = [google_project_service.artifactregistry]
}