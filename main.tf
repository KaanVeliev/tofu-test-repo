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
  default_region       = "eu01"
  iaas_custom_endpoint = "https://iaas.api.qa.stackit.cloud"
}

resource "stackit_network" "demo" {
  project_id = var.project_id
  name       = "kaan-im-demo"
}