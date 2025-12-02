terraform {
  required_version = ">= 1.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }

  # Uncomment to use remote state storage
  # backend "gcs" {
  #   bucket = "my-terraform-state"
  #   prefix = "docker-demo/state"
  # }
}
