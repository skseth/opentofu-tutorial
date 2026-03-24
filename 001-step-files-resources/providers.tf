terraform {
  backend "local" {
    path = ".local_state/terraform.tfstate"
  }

  required_version = "~> 1.6" 
  required_providers {
    local = {
      source = "hashicorp/local"
      version = "2.5.2"
    }
  }
}

provider "local" {
  # Configuration options
}
