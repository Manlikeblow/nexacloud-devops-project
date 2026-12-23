resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"

  content = "Welcome to ${var.project_name}"
}
