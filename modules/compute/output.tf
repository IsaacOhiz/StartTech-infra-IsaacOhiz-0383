# Only outputs, no resources
output "backend_instance_id" {
  value = aws_instance.backend.id
}
