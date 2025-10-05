data "google_artifact_registry_docker_image" "image" {
  location      = "us-central1"
  repository_id = var.docker_repo_name
  image_name = "private-repo-service:latest"
}

resource "google_cloud_run_v2_service" "default" {
  name     = "private-repo-service"
  location = var.location

  template {
    containers {
      image = data.google_artifact_registry_docker_image.image.self_link

      resources {
        limits = {
          cpu    = ".08"
          memory = "128Mi"
         }
         cpu_idle = true
      }
    }
  }
  deletion_protection = false
}

resource "google_cloud_run_v2_service_iam_member" "noauth" {
  project  = google_cloud_run_v2_service.default.project
  location = google_cloud_run_v2_service.default.location
  name     = google_cloud_run_v2_service.default.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}
