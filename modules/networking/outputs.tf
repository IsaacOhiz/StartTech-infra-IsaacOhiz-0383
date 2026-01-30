output "public_subnet_ids" {
  description = "List of IDs of public subnets"
  # Use the splat operator [*] because you likely have multiple subnets
  value = aws_subnet.public[*].id
}

output "web_sg_id" {
  description = "The ID of the security group"
  # We use .web.id because your grep confirmed the resource name is "web"
  value = aws_security_group.web.id
}