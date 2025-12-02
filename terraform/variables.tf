# Variables
variable "gcp_project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region to deploy resources"
  type        = string
  default     = "us-central1"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "docker-demo-app"
}

variable "container_image" {
  description = "Docker container image to deploy"
  type        = string
  default     = "ghcr.io/jrwentz/johnydemo1:latest"
}

variable "container_port" {
  description = "Port the container listens on"
  type        = number
  default     = 80
}