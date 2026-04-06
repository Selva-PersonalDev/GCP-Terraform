terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

module "vm" {
  source = "../../modules/vm"

  vm_name      = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone
}