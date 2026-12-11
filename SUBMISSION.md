# Submission

Fork URL: <!-- paste the URL of your fork here -->

## Files to commit

- [ ] `terraform/` with your root module and `modules/network/`

## Questions

Answer in your own words. Where a question asks for output, paste it in a code block.

### Q1. Paste the plan for adding the `qa` environment. How many resources, which addresses? Then paste the plan for removing it again. Why is `for_each` over a map safer than `count` for this?

**Your answer:**

```text
data.external.me: Reading...
data.external.me: Read complete after 1s [id=-]
module.network["dev"].data.aws_availability_zones.available: Reading...
module.network["qa"].data.aws_availability_zones.available: Reading...
module.network["staging"].data.aws_availability_zones.available: Reading...
module.network["dev"].aws_vpc.this: Refreshing state... [id=vpc-0d87655c15ef1c327]
module.network["staging"].aws_vpc.this: Refreshing state... [id=vpc-0a88892f0defc198d]
module.network["dev"].data.aws_availability_zones.available: Read complete after 1s [id=us-east-1]
module.network["staging"].data.aws_availability_zones.available: Read complete after 1s [id=us-east-1]
module.network["qa"].data.aws_availability_zones.available: Read complete after 1s [id=us-east-1]
module.network["dev"].aws_internet_gateway.this: Refreshing state... [id=igw-064309333e49dbeb0]
module.network["staging"].aws_internet_gateway.this: Refreshing state... [id=igw-08a7da06e8f547f25]
module.network["staging"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-0fcab280c2bffe43e]
module.network["dev"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-06defa10fe8325e44]
module.network["dev"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-0e3fecda47a72b11c]
module.network["dev"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-0ed3f3d6c2fbe06b7]
module.network["staging"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-0d7b6be294e104ac3]
module.network["dev"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-0453bd0d41216f299]
module.network["staging"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-049624da8ffeb0302]
module.network["staging"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-0dcbec5c1a94397b5]
module.network["dev"].aws_route_table.public: Refreshing state... [id=rtb-0a0124125e2868cc2]
module.network["staging"].aws_route_table.public: Refreshing state... [id=rtb-0ad06d1ad90510db8]
module.network["staging"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-02407c490bf8a63fb]
module.network["staging"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-0ea0b0103a621daeb]
module.network["dev"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-0341e6d39b6277bcc]
module.network["dev"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-0be2faac8132aa42b]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # module.network["qa"].aws_internet_gateway.this will be created
  + resource "aws_internet_gateway" "this" {
      + arn      = (known after apply)
      + id       = (known after apply)
      + owner_id = (known after apply)
      + region   = "us-east-1"
      + tags     = {
          + "Environment" = "qa"
          + "Name"        = "qa-igw"
        }
      + tags_all = {
          + "Environment" = "qa"
          + "Name"        = "qa-igw"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "saravanan"
        }
      + vpc_id   = (known after apply)
    }

  # module.network["qa"].aws_route_table.public will be created
  + resource "aws_route_table" "public" {
      + arn              = (known after apply)
      + id               = (known after apply)
      + owner_id         = (known after apply)
      + propagating_vgws = (known after apply)
      + region           = "us-east-1"
      + route            = [
          + {
              + cidr_block                 = "0.0.0.0/0"
              + gateway_id                 = (known after apply)
                # (12 unchanged attributes hidden)
            },
        ]
      + tags             = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-rt"
        }
      + tags_all         = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-rt"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "saravanan"
        }
      + vpc_id           = (known after apply)
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1a"] will be created
  + resource "aws_route_table_association" "public" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1b"] will be created
  + resource "aws_route_table_association" "public" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network["qa"].aws_subnet.private["us-east-1a"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1a"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.2.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1a"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1a"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "saravanan"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_subnet.private["us-east-1b"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1b"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.3.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1b"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1b"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "saravanan"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_subnet.public["us-east-1a"] will be created
  + resource "aws_subnet" "public" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1a"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.0.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = true
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1a"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1a"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "saravanan"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_subnet.public["us-east-1b"] will be created
  + resource "aws_subnet" "public" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1b"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.1.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = true
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1b"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1b"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "saravanan"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_vpc.this will be created
  + resource "aws_vpc" "this" {
      + arn                                  = (known after apply)
      + cidr_block                           = "10.30.0.0/16"
      + default_network_acl_id               = (known after apply)
      + default_route_table_id               = (known after apply)
      + default_security_group_id            = (known after apply)
      + dhcp_options_id                      = (known after apply)
      + enable_dns_hostnames                 = true
      + enable_dns_support                   = true
      + enable_network_address_usage_metrics = (known after apply)
      + id                                   = (known after apply)
      + instance_tenancy                     = "default"
      + ipv6_association_id                  = (known after apply)
      + ipv6_cidr_block                      = (known after apply)
      + ipv6_cidr_block_network_border_group = (known after apply)
      + main_route_table_id                  = (known after apply)
      + network_firewall_association         = (known after apply)
      + owner_id                             = (known after apply)
      + region                               = "us-east-1"
      + tags                                 = {
          + "Environment" = "qa"
          + "Name"        = "qa"
        }
      + tags_all                             = {
          + "Environment" = "qa"
          + "Name"        = "qa"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "saravanan"
        }
    }

Plan: 9 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  ~ vpc_ids = {
      + qa      = (known after apply)
        # (2 unchanged attributes hidden)
    }
```

Terraform plan to add 9 resources for the `qa` environment. Public subnets with `"10.30.0.0/24"` and `"10.30.1.0/24"`, and private subnets with `"10.30.2.0/24"` and `"10.30.3.0/24"`.

```text
data.external.me: Reading...
data.external.me: Read complete after 2s [id=-]
module.network["staging"].data.aws_availability_zones.available: Reading...
module.network["dev"].data.aws_availability_zones.available: Reading...
module.network["qa"].aws_vpc.this: Refreshing state... [id=vpc-080fd1e658e560719]
module.network["staging"].aws_vpc.this: Refreshing state... [id=vpc-0a88892f0defc198d]
module.network["dev"].aws_vpc.this: Refreshing state... [id=vpc-0d87655c15ef1c327]
module.network["dev"].data.aws_availability_zones.available: Read complete after 0s [id=us-east-1]
module.network["staging"].data.aws_availability_zones.available: Read complete after 0s [id=us-east-1]
module.network["dev"].aws_internet_gateway.this: Refreshing state... [id=igw-064309333e49dbeb0]
module.network["staging"].aws_internet_gateway.this: Refreshing state... [id=igw-08a7da06e8f547f25]
module.network["qa"].aws_internet_gateway.this: Refreshing state... [id=igw-08ed068f1babf13a8]
module.network["qa"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-0250b7d31e0951a70]
module.network["dev"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-06defa10fe8325e44]
module.network["staging"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-0fcab280c2bffe43e]
module.network["staging"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-0d7b6be294e104ac3]
module.network["qa"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-0e3eaed97cd3843e5]
module.network["qa"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-02f60c5d0b7627851]
module.network["dev"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-0453bd0d41216f299]
module.network["staging"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-0dcbec5c1a94397b5]
module.network["dev"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-0e3fecda47a72b11c]
module.network["dev"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-0ed3f3d6c2fbe06b7]
module.network["staging"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-049624da8ffeb0302]
module.network["qa"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-00a0234bd7f235a2f]
module.network["staging"].aws_route_table.public: Refreshing state... [id=rtb-0ad06d1ad90510db8]
module.network["qa"].aws_route_table.public: Refreshing state... [id=rtb-06ec4d19c82856601]
module.network["dev"].aws_route_table.public: Refreshing state... [id=rtb-0a0124125e2868cc2]
module.network["staging"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-02407c490bf8a63fb]
module.network["qa"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-06d10407593cb9bad]
module.network["qa"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-0fc88518003be5679]
module.network["dev"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-0be2faac8132aa42b]
module.network["dev"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-0341e6d39b6277bcc]
module.network["staging"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-0ea0b0103a621daeb]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  - destroy

Terraform will perform the following actions:

  # module.network["qa"].aws_internet_gateway.this will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_internet_gateway" "this" {
      - arn      = "arn:aws:ec2:us-east-1:686699774218:internet-gateway/igw-08ed068f1babf13a8" -> null
      - id       = "igw-08ed068f1babf13a8" -> null
      - owner_id = "686699774218" -> null
      - region   = "us-east-1" -> null
      - tags     = {
          - "Environment" = "qa"
          - "Name"        = "qa-igw"
        } -> null
      - tags_all = {
          - "Environment" = "qa"
          - "Name"        = "qa-igw"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "saravanan"
        } -> null
      - vpc_id   = "vpc-080fd1e658e560719" -> null
    }

  # module.network["qa"].aws_route_table.public will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_route_table" "public" {
      - arn              = "arn:aws:ec2:us-east-1:686699774218:route-table/rtb-06ec4d19c82856601" -> null
      - id               = "rtb-06ec4d19c82856601" -> null
      - owner_id         = "686699774218" -> null
      - propagating_vgws = [] -> null
      - region           = "us-east-1" -> null
      - route            = [
          - {
              - cidr_block                 = "0.0.0.0/0"
              - gateway_id                 = "igw-08ed068f1babf13a8"
                # (12 unchanged attributes hidden)
            },
        ] -> null
      - tags             = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-rt"
        } -> null
      - tags_all         = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-rt"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "saravanan"
        } -> null
      - vpc_id           = "vpc-080fd1e658e560719" -> null
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1a"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_route_table_association" "public" {
      - id             = "rtbassoc-0fc88518003be5679" -> null
      - region         = "us-east-1" -> null
      - route_table_id = "rtb-06ec4d19c82856601" -> null
      - subnet_id      = "subnet-0250b7d31e0951a70" -> null
        # (1 unchanged attribute hidden)
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1b"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_route_table_association" "public" {
      - id             = "rtbassoc-06d10407593cb9bad" -> null
      - region         = "us-east-1" -> null
      - route_table_id = "rtb-06ec4d19c82856601" -> null
      - subnet_id      = "subnet-0e3eaed97cd3843e5" -> null
        # (1 unchanged attribute hidden)
    }

  # module.network["qa"].aws_subnet.private["us-east-1a"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "private" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-02f60c5d0b7627851" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1a" -> null
      - availability_zone_id                           = "use1-az1" -> null
      - cidr_block                                     = "10.30.2.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-02f60c5d0b7627851" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = false -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1a"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1a"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "saravanan"
        } -> null
      - vpc_id                                         = "vpc-080fd1e658e560719" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_subnet.private["us-east-1b"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "private" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-00a0234bd7f235a2f" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1b" -> null
      - availability_zone_id                           = "use1-az2" -> null
      - cidr_block                                     = "10.30.3.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-00a0234bd7f235a2f" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = false -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1b"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1b"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "saravanan"
        } -> null
      - vpc_id                                         = "vpc-080fd1e658e560719" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_subnet.public["us-east-1a"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "public" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-0250b7d31e0951a70" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1a" -> null
      - availability_zone_id                           = "use1-az1" -> null
      - cidr_block                                     = "10.30.0.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-0250b7d31e0951a70" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = true -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1a"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1a"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "saravanan"
        } -> null
      - vpc_id                                         = "vpc-080fd1e658e560719" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_subnet.public["us-east-1b"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "public" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-0e3eaed97cd3843e5" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1b" -> null
      - availability_zone_id                           = "use1-az2" -> null
      - cidr_block                                     = "10.30.1.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-0e3eaed97cd3843e5" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = true -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1b"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1b"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "saravanan"
        } -> null
      - vpc_id                                         = "vpc-080fd1e658e560719" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_vpc.this will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_vpc" "this" {
      - arn                                  = "arn:aws:ec2:us-east-1:686699774218:vpc/vpc-080fd1e658e560719" -> null
      - assign_generated_ipv6_cidr_block     = false -> null
      - cidr_block                           = "10.30.0.0/16" -> null
      - default_network_acl_id               = "acl-000a1b7fc24fb0fa4" -> null
      - default_route_table_id               = "rtb-0b241d59a83835957" -> null
      - default_security_group_id            = "sg-043691ba5b6abec3b" -> null
      - dhcp_options_id                      = "dopt-0d5b6b21a0df85bf4" -> null
      - enable_dns_hostnames                 = true -> null
      - enable_dns_support                   = true -> null
      - enable_network_address_usage_metrics = false -> null
      - id                                   = "vpc-080fd1e658e560719" -> null
      - instance_tenancy                     = "default" -> null
      - ipv6_netmask_length                  = 0 -> null
      - main_route_table_id                  = "rtb-0b241d59a83835957" -> null
      - network_firewall_association         = [] -> null
      - owner_id                             = "686699774218" -> null
      - region                               = "us-east-1" -> null
      - tags                                 = {
          - "Environment" = "qa"
          - "Name"        = "qa"
        } -> null
      - tags_all                             = {
          - "Environment" = "qa"
          - "Name"        = "qa"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "saravanan"
        } -> null
        # (4 unchanged attributes hidden)
    }

Plan: 0 to add, 0 to change, 9 to destroy.

Changes to Outputs:
  ~ vpc_ids = {
      - qa      = "vpc-080fd1e658e560719"
        # (2 unchanged attributes hidden)
    }
```

It is safer here to use `for_each` instead of a `count` because `count` depends on the index of each item on a list while `for_each` uses keys to map items (i.e., 'dev', 'staging', 'qa', instead of 0, 1, 2), so adding and removing environments using `for_each` does not shift resource indexes. With `count`, removing an item can shift indexes and cause unintended resource replacements.

### Q2. You first wrote `count` for the subnets and then removed the first availability zone. What did the plan want to do to the other subnets, and why? How does `for_each` avoid it?

**Your answer:**

Understanding from the `experiments/count-vs-for-each/` part:

```text
Terraform will perform the following actions:

  # terraform_data.by_count[0] will be updated in-place
  ~ resource "terraform_data" "by_count" {
        id     = "71c1f7f3-fd92-528f-23f8-3a9dcf6e272c"
      ~ input  = "us-east-1a" -> "us-east-1b"
      ~ output = "us-east-1a" -> (known after apply)
    }

  # terraform_data.by_count[1] will be updated in-place
  ~ resource "terraform_data" "by_count" {
        id     = "b4e7c21b-db9e-cb02-da7f-f74412601049"
      ~ input  = "us-east-1b" -> "us-east-1c"
      ~ output = "us-east-1b" -> (known after apply)
    }

  # terraform_data.by_count[2] will be destroyed
  # (because index [2] is out of range for count)
  - resource "terraform_data" "by_count" {
      - id     = "40a4ca9f-ff40-e1bd-9c4a-43606e6012eb" -> null
      - input  = "us-east-1c" -> null
      - output = "us-east-1c" -> null
    }

  # terraform_data.by_key["us-east-1a"] will be destroyed
  # (because key ["us-east-1a"] is not in for_each map)
  - resource "terraform_data" "by_key" {
      - id     = "76dbb322-a76a-fc60-48ee-c849d95734c3" -> null
      - input  = "us-east-1a" -> null
      - output = "us-east-1a" -> null
    }

Plan: 0 to add, 2 to change, 2 to destroy.
```

Since `count` works based on indexes of the list, it just looks at the new list with "us-east-1b" on the 0th index while the old list had "us-east-1a", which means it considers updating 0th index with "us-east-1b" on the resource. Similary, 1st index had "us-east-1b" on the old list , now has "us-east-1c" in the new list so updated. Now, there is no 2nd index in the new list, so the last member of the old list "us-east-1c" gets destroyed as shown above. 

But, the expected behavior would be to destroy just the resource for "us-east-1a" because that was not present in the new list. This is exactly what `for_each` does for us as shown above.

So, keeping this in mind, if we had `count` for the subnets and thenwe removed the first availability zone, terraform would destroy and recreate the remaining subnets because removing the first availability zone shifted their numeric indexes, making terraform associate existing subnets with different configurations. But, with `for_each`, each subnet has a key (i.e., availability zone), so removing one zone affects only its corresponding subnet without disturbing the others.

### Q3. Paste the output of `./verify.sh`. It must end with **ALL CHECKS PASSED**.

**Your answer:**

```text
== The module ==
PASS  terraform/modules/network has main.tf, variables.tf and outputs.tf
PASS  variable name has a type and a description
PASS  variable cidr has a type and a description
PASS  variable az_count has a type and a description
PASS  variable enable_nat has a type and a description
PASS  validation blocks on name, cidr and az_count (at least 3)
PASS  enable_nat defaults to false
PASS  subnets use for_each (not count) and cidrsubnet()
PASS  the NAT gateway is conditional (count = var.enable_nat ...)
PASS  outputs: vpc_id, public_subnet_ids and private_subnet_ids
== The root configuration ==
PASS  the module is called once, with for_each over var.environments
PASS  terraform fmt -check is clean
PASS  terraform validate passes
PASS  a CIDR outside /16-/20 is rejected by your validation (try /8)
PASS  no state file, .terraform/ or tfvars committed
PASS  no AWS keys in the repository
== The networks in AWS ==
Your handle (from your IAM user name): saravanan
PASS  exactly two VPCs, for dev and staging (qa was added and removed again)
PASS  dev is 10.10.0.0/16 and staging is 10.20.0.0/16
PASS  dev: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  dev: the public subnets route to the internet gateway, the private ones do not
PASS  staging: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  staging: the public subnets route to the internet gateway, the private ones do not
PASS  no NAT Gateway exists (enable_nat is off)
== Terraform state ==
PASS  the state tracks both environments, and only those
PASS  terraform plan finds nothing to change

ALL CHECKS PASSED (25/25)
```

### Q4. **Tear down.** Paste the output of `./verify-teardown.sh`. It must end with **TEARDOWN VERIFIED**.

**Your answer:**

```text
Checking account 686699774218, region us-east-1
Your handle: saravanan
PASS  no VPC tagged lab=terraform-vpc-module and student=saravanan
PASS  no NAT Gateway tagged lab=terraform-vpc-module and student=saravanan (they bill every hour)
PASS  no Elastic IP tagged lab=terraform-vpc-module and student=saravanan
PASS  no internet gateway tagged lab=terraform-vpc-module and student=saravanan
PASS  no subnet tagged lab=terraform-vpc-module and student=saravanan
PASS  no state file left in terraform/

TEARDOWN VERIFIED (6/6) in account 686699774218
```
