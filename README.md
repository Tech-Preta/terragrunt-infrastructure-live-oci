# Terragrunt OCI instance example

This repository is a starting point for managing an existing Oracle Cloud
Infrastructure (OCI) compute instance with Terragrunt and OpenTofu/Terraform.
The example imports the instance; the compartment, subnet, and network security
groups are supplied by OCID and are not managed as separate resources here.

## Layout

- `root.hcl`: shared OCI provider configuration, using the region in
  `prod/us-ashburn-1/region.hcl`.
- `modules/compute-instance/`: Terraform module for the instance.
- `prod/us-ashburn-1/compute-instance/terragrunt.hcl`: live configuration and
  import target for the production instance.

The local state is saved beside the Terragrunt configuration and is ignored by
Git. It is suitable only as a single-user example; use a secured remote backend
before collaborating or running this in automation.

## Prerequisites

1. Install the versions listed in `mise.toml`.
2. Configure OCI API-key authentication in `~/.oci/config` (or use the
   authentication method supported by the OCI Terraform provider).
3. Export the existing instance's values before running Terragrunt:

   - `OCI_INSTANCE_OCID`
   - `OCI_COMPARTMENT_OCID`
   - `OCI_AVAILABILITY_DOMAIN`
   - `OCI_INSTANCE_DISPLAY_NAME`
   - `OCI_INSTANCE_SHAPE`
   - `OCI_SUBNET_OCID`
   - `OCI_SOURCE_IMAGE_OCID`
   - `OCI_ASSIGN_PUBLIC_IP` (`true` or `false`)
   - `OCI_NSG_OCIDS` (comma-separated OCIDs; use an empty value if none)
   - `OCI_INSTANCE_OCPUS` and `OCI_INSTANCE_MEMORY_GBS` for flexible shapes

The values must describe the instance as it currently exists. In particular,
the image, shape configuration, public-IP setting, and attached NSGs should be
checked in the OCI Console or with the OCI CLI before importing.

## Import and verify

From `prod/us-ashburn-1/compute-instance/`, initialize and review the import
plan:

```sh
terragrunt init
terragrunt plan
```

The Terraform import block imports the existing instance when you apply. Review
the plan and correct the inputs until it shows no unintended changes before
running `terragrunt apply`. The module has `prevent_destroy` enabled so an
accidental replacement or destroy is blocked.

This first example manages the compute instance only. The subnet and NSGs are
referenced, not imported. Dedicated block volumes and their attachments should
be added as separate resources after their OCIDs and current attachment
properties have been inventoried.