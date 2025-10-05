output "python_repository_url" {
  description = "The URL for the Python repository to be used with pip/twine."
  value       = "https://${var.location}-python.pkg.dev/${var.project_id}/${google_artifact_registry_repository.python_repo.repository_id}/simple/"
}

output "python_repository_id" {
  description = "The ID of the Python repository."
  value       = google_artifact_registry_repository.python_repo.repository_id
}

output "cloud_function_url" {
  description = "The URL of the deployed Cloud Function."
  value       = google_cloudfunctions2_function.cloud_function.url
}

output "service_url" {
  description = "The URL of the deployed Cloud Run service."
  value       = google_cloud_run_v2_service.default.uri
}