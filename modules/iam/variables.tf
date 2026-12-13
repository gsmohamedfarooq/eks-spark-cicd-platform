variable "name_prefix" {
  description = "Prefix used to name IAM roles"
  type        = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
