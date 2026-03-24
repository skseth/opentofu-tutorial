
output "filename" {
  value = local_file.textfile.filename
}

output "permission" {
  value = local_file.textfile.file_permission
}