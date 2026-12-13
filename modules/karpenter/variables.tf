variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}


variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}

