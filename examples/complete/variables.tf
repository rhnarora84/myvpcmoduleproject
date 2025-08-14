variable "vpc_config" {
  description = "Configuration for the VPC module"
  type = object({
    cidr = string
    name = string

  })

  validation {
      condition     = can(cidrhost(var.vpc_config.cidr, 0))
      error_message = "CIDR must be in the format x.x.x.x/x"
    }

}


variable "subnet_config" {
  description = "Configuration for the subnets in the VPC"
  type = map(object({
    cidr_block = string
    name = string
    availability_zone = string
    public = optional(bool, false) # Optional field to indicate if the subnet is public
  }))

    validation {
        condition     = alltrue([for subnet in var.subnet_config : can(cidrhost(subnet.cidr_block, 0))])
        error_message = "All CIDR blocks must be in the format x.x.x.x/x"
        }

  
}
