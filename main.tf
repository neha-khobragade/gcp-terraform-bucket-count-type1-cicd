terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0, < 7.0"
    }
  }

  backend "gcs" {
    bucket = "neha-tfstate-bucket-count-cicd"
    prefix = "terraform/buckets"
  }
}

provider "google" {
  project = "reliable-vector-511307-h6"
  region  = "asia-south1"
}
resource "google_storage_bucket" "buckets" {
  count                       = 3
  name                        = "neha-bucket-${count.index + 1}-12345"
  location                    = "ASIA-SOUTH1"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = true
}

output "bucket_names" {
  value = [for b in google_storage_bucket.buckets : b.name]
}