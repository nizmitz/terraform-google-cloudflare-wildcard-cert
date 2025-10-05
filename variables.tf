variable "cloudflare_api_key" {
  description = "Cloudflare API key"
  type        = string
}

variable "general" {
  description = ""
  type = object({
    region      = string
    project     = string
    vpc_network = string
    subnetwork  = string
    zone        = string
    domain_name = string
    email       = string
  })
  default = {
    region      = "asia-southeast1"
    project     = "some-random-project"
    vpc_network = "some-random-project-vpc"
    subnetwork  = "some-random-project-subnet"
    zone        = "asia-southeast1-a"
    domain_name = "somedomain.com"
    email       = "someemail@gmail.com"
  }
}

variable "compute_configuration" {
  type = object({
    os_project   = string
    os_family    = string
    ssh_user     = string
    name         = string
    machine_type = string
    description  = string
    network_tags = list(string)
    disk_size    = number
  })
  default = {
    os_family    = "debian-12"
    os_project   = "debian-cloud"
    ssh_user     = "terraform"
    name         = "wildcard-ssl-generator"
    machine_type = "e2-micro"
    description  = "wildcard-ssl-generator"
    network_tags = ["wildcard-ssl-generator"]
    disk_size    = 10
  }
  description = "common configuration for all compute instances"
}


variable "firewall_rules" {
  type = object({
    name          = string
    source_ranges = list(string)
    target_tags   = list(string)
    target_ports  = list(string)
  })
  default = {
    name          = "allow-wildcard-ssl-generator"
    source_ranges = ["0.0.0.0/0"]
    target_tags   = ["wildcard-ssl-generator"]
    target_ports  = ["22", "443"]
  }
}
