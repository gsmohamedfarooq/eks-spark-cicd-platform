variable "name" {
  description = "Name of the security group"
  type        = string
}

variable "description" {
  description = "Description of the security group"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the security group will be created"
  type        = string
}

variable "ingress_rules" {
  description = "Ingress rules for the security group"
  type = list(object({
    description                  = string
    from_port                    = number
    to_port                      = number
    protocol                     = string
    cidr_blocks                  = optional(list(string), [])
    source_security_group_id     = optional(string)
  }))
  default = []
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
