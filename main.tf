terraform {
  required_providers {
    stackit = {
      source = "stackitcloud/stackit"
    }
  }
}

variable "project_id" {
  type = string
}

provider "stackit" {
  default_region                = "eu01"
  objectstorage_custom_endpoint = "https://object-storage.api.qa.stackit.cloud"
}

resource "stackit_objectstorage_bucket" "demo" {
  project_id = var.project_id
  name       = "kaan-im-demo-1"
}