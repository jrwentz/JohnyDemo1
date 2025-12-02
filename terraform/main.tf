# Terraform configuration for deploying the containerized website
# This is a learning example showing infrastructure as code concepts


# Example: Deploy to Google Cloud Run
# This file shows how to deploy the Docker container to Google Cloud Run

# Note: This is a simplified example for learning purposes
# Production deployments would include additional security, monitoring, and custom domains

# Enable required Google Cloud APIs
resource "google_project_service" "cloud_run_api" {
  project            = var.gcp_project_id
  service            = "run.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "artifact_registry_api" {
  project            = var.gcp_project_id
  service            = "artifactregistry.googleapis.com"
  disable_on_destroy = false
}


resource "google_artifact_registry_repository" "remote_github_repo" {
  project       = var.gcp_project_id
  location      = "us"
  repository_id = "github"
  description   = "example remote common repository with docker upstream"
  format        = "DOCKER"
  mode          = "REMOTE_REPOSITORY"
  remote_repository_config {
    common_repository {
      uri = "https://ghcr.io"
    }
  }
}

locals {
  full_container_image = "${google_artifact_registry_repository.remote_github_repo.registry_uri}/jrwentz/${var.container_image}"
}

# Cloud Run Service
resource "google_cloud_run_v2_service" "app" {
  name                = var.app_name
  location            = var.gcp_region
  project             = var.gcp_project_id
  deletion_protection = false

  template {
    containers {
      image = local.full_container_image

      ports {
        container_port = var.container_port
      }

      # Resource limits
      resources {
        limits = {
          cpu    = "1000m"
          memory = "512Mi"
        }
      }
    }

  }

  scaling {
    max_instance_count = 1
    min_instance_count = 0
  }

  # Wait for the API to be enabled
  depends_on = [google_project_service.cloud_run_api]
}

# Allow public (unauthenticated) access
resource "google_cloud_run_v2_service_iam_member" "public_access" {
  project  = var.gcp_project_id
  name     = google_cloud_run_v2_service.app.name
  location = google_cloud_run_v2_service.app.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}


