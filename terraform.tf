terraform {
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.28"
    }

    helm = {
      source = "hashicorp/helm"
      version = "~>2.0"
    }
  }
  required_version = ">=1.2"
}
