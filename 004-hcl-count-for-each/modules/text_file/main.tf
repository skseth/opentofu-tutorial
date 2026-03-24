
resource "local_file" "textfile" {
  filename = var.filename
  content = var.content
  file_permission = var.file_permission
} 
