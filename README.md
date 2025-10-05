## TERRAFORM-GOOGLE-CLODUFLARE-WILDCARD-CERTIFICATE

pre-requisite for it to run
* ansible
* terraform

how to run
clone the thing
create a terraform.tfvars fill it with the necessary information regarding the domain and all
run this
```
export ANSIBLE_CONFIG=$(pwd)/ansible/ansible.cfg
```
terraform plan -out plan.tfplan
terraform apply 'plan.tfplan'
the wild card certificate will be in the ssl folder

P.S this only tested on mac


<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.13.0 |
| <a name="requirement_ansible"></a> [ansible](#requirement\_ansible) | ~>1.3.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | ~>7.0.0 |
| <a name="requirement_google-beta"></a> [google-beta](#requirement\_google-beta) | ~>7.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_ansible"></a> [ansible](#provider\_ansible) | 1.3.0 |
| <a name="provider_google"></a> [google](#provider\_google) | 7.0.1 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_firewall_rules"></a> [firewall\_rules](#module\_firewall\_rules) | terraform-google-modules/network/google//modules/firewall-rules | ~>12.0.0 |

## Resources

| Name | Type |
|------|------|
| [ansible_host.vm_inventory](https://registry.terraform.io/providers/ansible/ansible/latest/docs/resources/host) | resource |
| [ansible_playbook.wilcard_ssl_generator_playbook](https://registry.terraform.io/providers/ansible/ansible/latest/docs/resources/playbook) | resource |
| [google_compute_address.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_address) | resource |
| [google_compute_instance.vm_instances](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_instance) | resource |
| [google_compute_image.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/compute_image) | data source |
| [google_compute_network.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/compute_network) | data source |
| [google_compute_subnetwork.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/compute_subnetwork) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cloudflare_api_key"></a> [cloudflare\_api\_key](#input\_cloudflare\_api\_key) | Cloudflare API key | `string` | n/a | yes |
| <a name="input_compute_configuration"></a> [compute\_configuration](#input\_compute\_configuration) | common configuration for all compute instances | <pre>object({<br/>    os_project   = string<br/>    os_family    = string<br/>    ssh_user     = string<br/>    name         = string<br/>    machine_type = string<br/>    description  = string<br/>    network_tags = list(string)<br/>    disk_size    = number<br/>  })</pre> | <pre>{<br/>  "description": "wildcard-ssl-generator",<br/>  "disk_size": 10,<br/>  "machine_type": "e2-micro",<br/>  "name": "wildcard-ssl-generator",<br/>  "network_tags": [<br/>    "wildcard-ssl-generator"<br/>  ],<br/>  "os_family": "debian-12",<br/>  "os_project": "debian-cloud",<br/>  "ssh_user": "terraform"<br/>}</pre> | no |
| <a name="input_firewall_rules"></a> [firewall\_rules](#input\_firewall\_rules) | n/a | <pre>object({<br/>    name          = string<br/>    source_ranges = list(string)<br/>    target_tags   = list(string)<br/>    target_ports  = list(string)<br/>  })</pre> | <pre>{<br/>  "name": "allow-wildcard-ssl-generator",<br/>  "source_ranges": [<br/>    "0.0.0.0/0"<br/>  ],<br/>  "target_ports": [<br/>    "22",<br/>    "443"<br/>  ],<br/>  "target_tags": [<br/>    "wildcard-ssl-generator"<br/>  ]<br/>}</pre> | no |
| <a name="input_general"></a> [general](#input\_general) | n/a | <pre>object({<br/>    region      = string<br/>    project     = string<br/>    vpc_network = string<br/>    subnetwork  = string<br/>    zone        = string<br/>    domain_name = string<br/>    email       = string<br/>  })</pre> | <pre>{<br/>  "domain_name": "somedomain.com",<br/>  "email": "someemail@gmail.com",<br/>  "project": "some-random-project",<br/>  "region": "asia-southeast1",<br/>  "subnetwork": "some-random-project-subnet",<br/>  "vpc_network": "some-random-project-vpc",<br/>  "zone": "asia-southeast1-a"<br/>}</pre> | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
