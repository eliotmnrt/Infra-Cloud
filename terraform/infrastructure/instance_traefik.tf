module "traefik" {
  source                         = "../modules/instance"
  instance_name                  = "traefik"
  instance_count                 = 1
  instance_keypair               = "default_key"
  instance_security_groups       = ["consul", "ssh-internal", "all_internal", "node_exporter", "proxy" ]
  instance_network_internal      = var.network_internal_dev
  instance_ssh_key               = var.ssh_public_key_default_user
  instance_network_external_name = var.network_external_name
  instance_network_external_id   = var.network_external_id
  public_floating_ip             = true
  public_floating_ip_fixed       = "179.237.118.135"
  instance_default_user          = var.default_user

  metadatas                      = {
    environment = "dev"
    app = "traefik"
  }
}