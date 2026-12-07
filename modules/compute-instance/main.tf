import {
  to = oci_core_instance.this
  id = var.instance_ocid
}

resource "oci_core_instance" "this" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  display_name        = var.display_name
  shape               = var.shape

  dynamic "shape_config" {
    for_each = var.shape_config == null ? [] : [var.shape_config]
    content {
      ocpus         = shape_config.value.ocpus
      memory_in_gbs = shape_config.value.memory_in_gbs
    }
  }

  create_vnic_details {
    subnet_id        = var.subnet_ocid
    assign_public_ip = var.assign_public_ip
    nsg_ids          = var.nsg_ocids
  }

  source_details {
    source_type = "image"
    source_id   = var.source_image_ocid
  }

  lifecycle {
    prevent_destroy = true
  }
}
