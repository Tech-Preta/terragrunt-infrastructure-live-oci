output "instance_ocid" {
  description = "OCID of the managed instance."
  value       = oci_core_instance.this.id
}

output "primary_private_ip" {
  description = "Primary private IP address of the instance."
  value       = oci_core_instance.this.private_ip
}

output "primary_vnic_id" {
  description = "OCID of the primary VNIC."
  value       = oci_core_instance.this.primary_vnic_id
}
