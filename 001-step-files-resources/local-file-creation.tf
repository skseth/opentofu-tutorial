
data "local_file" "example" {
  filename = "${path.module}/existing.txt"
}

resource "local_file" "foo" {
   file_permission = "0400"
   filename = "foo.txt"
   content = local_file.example.content
}

resource "local_file" "bar" {
  filename = "bar.txt"
  content = "Hello Terraform re:invent 2024"
  file_permission = "0400"
} 

