# Terraform configuration for deploying the containerized website
# This is a learning example showing infrastructure as code concepts


# Example: Deploy to Google Cloud Run
# This file shows how to deploy the Docker container to Google Cloud Run

# Note: This is a simplified example for learning purposes
# Production deployments would include additional security, monitoring, and custom domains

# Enable required Google Cloud APIs
resource "google_project_service" "cloud_run_api" {
  service = "run.googleapis.com"

  disable_on_destroy = false
}

resource "google_project_service" "artifact_registry_api" {
  service = "artifactregistry.googleapis.com"

  disable_on_destroy = false
}

# Cloud Run Service
resource "google_cloud_run_v2_service" "app" {
  name     = var.app_name
  location = var.gcp_region

  template {
    containers {
      image = var.container_image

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
resource "google_cloud_run_service_iam_member" "public_access" {
  service  = google_cloud_run_v2_service.app.name
  location = google_cloud_run_v2_service.app.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}


