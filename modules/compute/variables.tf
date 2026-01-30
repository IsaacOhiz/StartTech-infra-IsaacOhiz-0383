variable "project_name" {}
variable "ami_id" {
  type = string
  description = "AMI ID"
}
variable "instance_type" {}
variable "key_name" {}
variable "subnet_ids" {
  type = list(string)
}
variable "security_group_id" {}
