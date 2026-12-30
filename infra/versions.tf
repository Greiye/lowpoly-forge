terraform {
  required_version = ">= 1.6"
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.72"
    }
  }
}

# Token comes from the HCLOUD_TOKEN environment variable.
provider "hcloud" {}
