terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

locals {
  project_directories = toset([
    "deploy",
    "configs",
    "logs",
  ])
}

resource "local_file" "project_dirs" {
  for_each = local.project_directories

  filename = "${path.module}/${each.value}/.gitkeep"
  content  = ""
}

resource "local_file" "app_config" {
  filename = "${path.module}/configs/app_config.json"

  content = jsonencode({
    project_name = var.project_name
    version      = var.app_version
    author       = var.author
  })

  depends_on = [local_file.project_dirs]
}
