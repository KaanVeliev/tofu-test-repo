terraform {
  required_providers {
    terraform = {
      source = "terraform.io/builtin/terraform"
    }
  }
}

resource "terraform_data" "hello" {
  input = "hello from git"
  
    provisioner "local-exec" {
    command = "sleep 60"
  }
}
