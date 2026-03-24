
data "local_file" "existing" {
  filename = "${path.root}/existing.txt"
}

module "foo" {
  source = "./modules/text_file"
  filename = "foo.txt"
  content = data.local_file.existing.content
}

module "bar" {
  source = "./modules/text_file"
  filename = "bar.txt"
  content = "Hello Terraform re:invent 2024"
  file_permission = "0644"
}

