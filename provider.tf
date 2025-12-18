Fichier provider.tf
terraform {
required_providers {
proxmox = {
source = "Telmate/proxmox"
version = "3.0.2-rc05"
}
}
}
provider "proxmox" {
pm_api_url = var.api
pm_api_token_id = var.token_id
pm_api_token_secret = var.token_secret
pm_tls_insecure = var.tls
}

