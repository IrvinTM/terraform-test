terraform {
  required_version = ">= 1.5"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

locals {
  gke_cluster = "testing-the-local-output-xdxd"
}


provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  description = "My google project"
  type        = string
}

variable "region" {
  description = "My google region"
  type        = string
  default     = "us-central1"
}

resource "google_container_cluster" "primary" {
  name                = "my-first-gke-cluster"
  location            = var.region
  deletion_protection = false
  node_config {
    preemptible = true
    machine_type = "e2-medium"
  }
  enable_autopilot = true
  depends_on          = [google_project_service.gke_api]
}

output "test_locals" {
  value = local.gke_cluster
}

output "cluster_name" {
  value = google_container_cluster.primary.name
}

output "region" {
  value = google_container_cluster.primary.location
}

output "project" {
  value = google_container_cluster.primary.project
}

output "autopilot" {
  value = google_container_cluster.primary.enable_autopilot
}

output "aaaa-name_with_concat" {
  value = "test value with concat ${google_container_cluster.primary.name}"
}

resource "google_project_service" "gke_api" {
    project = var.project_id
    service = "container.googleapis.com"
    disable_on_destroy = false
}

