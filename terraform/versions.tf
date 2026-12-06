terraform {
  required_version = ">= 1.6"

  required_providers {
    credvane = {
      source  = "commitwisedev/credvane"
      version = "~> 0.1"
    }
  }
}

# The address and an admin API key (Site settings → API keys). Leave them out here and set CREDVANE_BASE_URL and
# CREDVANE_API_KEY in the environment instead, so the key stays out of files.
provider "credvane" {
  base_url = var.credvane_url
}
