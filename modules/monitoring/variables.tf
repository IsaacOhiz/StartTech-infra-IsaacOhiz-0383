variable "project_name" {
  type        = string
  description = "Project name"
}

variable "backend_instance_ids" {
  type        = list(string)
  description = "List of backend EC2 instance IDs"
}
