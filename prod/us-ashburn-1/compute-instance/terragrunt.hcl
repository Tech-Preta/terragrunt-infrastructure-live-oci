include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/compute-instance"
}

# Keep this example's local state outside Terragrunt's temporary cache.
remote_state {
  backend = "local"
  config = {
    path = "${get_terragrunt_dir()}/terraform.tfstate"
  }
}

inputs = {
  instance_ocid       = get_env("OCI_INSTANCE_OCID")
  compartment_ocid    = get_env("OCI_COMPARTMENT_OCID")
  availability_domain = get_env("OCI_AVAILABILITY_DOMAIN")
  display_name        = get_env("OCI_INSTANCE_DISPLAY_NAME")
  shape               = get_env("OCI_INSTANCE_SHAPE")
  subnet_ocid         = get_env("OCI_SUBNET_OCID")
  source_image_ocid   = get_env("OCI_SOURCE_IMAGE_OCID")
  assign_public_ip    = tobool(get_env("OCI_ASSIGN_PUBLIC_IP"))
  nsg_ocids           = compact([for id in split(",", get_env("OCI_NSG_OCIDS")) : trimspace(id)])
  shape_config = get_env("OCI_INSTANCE_OCPUS", "") == "" ? null : {
    ocpus         = tonumber(get_env("OCI_INSTANCE_OCPUS"))
    memory_in_gbs = tonumber(get_env("OCI_INSTANCE_MEMORY_GBS"))
  }
}
