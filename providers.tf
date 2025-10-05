terraform {
  required_version = "~> 1.13.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~>7.0.0"
    }

    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~>7.0.0"
    }

    ansible = {
      source  = "ansible/ansible"
      version = "~>1.3.0"
    }
  }
}

provider "google" {
  default_labels = {
    provisioner = "terraform-google-cloudflare-wildcard"
  }
}

provider "google-beta" {
  default_labels = {
    provisioner = "terraform-google-cloudflare-wildcard"
  }
}
