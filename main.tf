data "google_compute_network" "this" {
  name    = var.general.vpc_network
  project = var.general.project
}

data "google_compute_subnetwork" "this" {
  name    = var.general.subnetwork
  project = var.general.project
  region  = var.general.region
}

data "google_compute_image" "this" {
  family  = var.compute_configuration.os_family
  project = var.compute_configuration.os_project
}

resource "google_compute_address" "this" {
  name    = "ssl-wildcard-external-ip"
  project = var.general.project
  region  = var.general.region
}

module "firewall_rules" {
  source       = "terraform-google-modules/network/google//modules/firewall-rules"
  version      = "~>12.0.0"
  project_id   = var.general.project
  network_name = data.google_compute_network.this.self_link

  ingress_rules = [{
    name          = var.firewall_rules.name
    priority      = 1000
    source_ranges = var.firewall_rules.source_ranges
    target_tags   = var.firewall_rules.target_tags
    allow = [{
      protocol = "tcp"
      ports    = var.firewall_rules.target_ports
    }]
  }]
}

resource "google_compute_instance" "vm_instances" {

  name         = var.compute_configuration.name
  machine_type = var.compute_configuration.machine_type
  project      = var.general.project
  zone         = "${var.general.region}-a"

  deletion_protection = false

  tags = var.compute_configuration.network_tags

  boot_disk {
    initialize_params {
      image = data.google_compute_image.this.self_link
      size  = var.compute_configuration.disk_size
    }
  }


  network_interface {
    network    = data.google_compute_network.this.self_link
    subnetwork = data.google_compute_subnetwork.this.self_link
    access_config {
      nat_ip = google_compute_address.this.address
    }
  }

}

resource "ansible_host" "vm_inventory" {

  name = var.compute_configuration.name

  groups = [var.compute_configuration.name]

  depends_on = [
    google_compute_instance.vm_instances
  ]
}

resource "ansible_playbook" "wilcard_ssl_generator_playbook" {

  playbook = "ansible/playbooks/nginx-cloudflare.yml"

  name = var.compute_configuration.name

  check_mode = false
  diff_mode  = false

  extra_vars = {
    ansible_ssh_args   = "--tunnel-through-iap --zone=${var.general.region}-a --project=${var.general.project} --quiet --strict-host-key-checking=no"
    ansible_inventory  = "ansible/inventory.yml"
    become_var         = true
    wait_for_minutes   = 1
    cloudflare_api_key = var.cloudflare_api_key
    domain_name        = var.general.domain_name
    email              = var.general.email
  }

  ignore_playbook_failure = false
  replayable              = false

  depends_on = [
    ansible_host.vm_inventory
  ]
}
