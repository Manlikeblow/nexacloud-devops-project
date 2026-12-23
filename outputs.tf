output "project_name" {
  description = "The name of my project"
  value       = var.project_name
}

output "file_name" {
  description = "The file created by Terraform"
  value       = local_file.hello.filename
}

output "file_content" {
  description = "The content of the file"
  value       = local_file.hello.content
}
