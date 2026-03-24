terraform {
  required_version = ">= 1.0.0"
  required_providers {
    stackit = {
      source  = "stackitcloud/stackit"
      version = ">= 0.1.0" # Use a stable version
    }
  }
}
