terraform {
  backend "gcs" {
    bucket  = "gcp-tfstate-bucket-selva-dev"
    prefix  = "dev/terraform"
  }
}