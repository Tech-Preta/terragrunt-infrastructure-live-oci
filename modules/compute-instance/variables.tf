variable "availability_domain" {
  description = "Availability domain of the existing instance."
  type        = string
}

variable "assign_public_ip" {
  description = "Whether the primary VNIC has a public IP."
  type        = bool
}

variable "compartment_ocid" {
  description = "OCID of the compartment containing the instance."
  type        = string
}

variable "display_name" {
  description = "Display name of the existing instance."
  type        = string
}

variable "instance_ocid" {
  description = "OCID of the existing instance to import."
  type        = string
}

variable "nsg_ocids" {
  description = "OCIDs of the network security groups attached to the primary VNIC."
  type        = list(string)
}

variable "shape" {
  description = "Shape of the existing instance."
  type        = string
}

variable "shape_config" {
  description = "OCPU and memory configuration for a flexible shape; null for fixed shapes."
  type = object({
    ocpus         = number
    memory_in_gbs = number
  })
  default = null
}

variable "source_image_ocid" {
  description = "OCID of the image from which the existing instance was launched."
  type        = string
}

variable "subnet_ocid" {
  description = "OCID of the subnet used by the primary VNIC."
  type        = string
}
