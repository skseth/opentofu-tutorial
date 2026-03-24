
locals {
  
  new_files = ["foo.txt", "bar.txt"]
  new_files_map = { for filename in local.new_files : filename => "This is ${filename}" }

}

module "foo_map" {
  for_each = local.new_files_map
  source = "./modules/text_file"
  filename = "map${each.key}"
  content = each.value
}


module "foo_set" {
  for_each = toset(local.new_files)
  source = "./modules/text_file"
  filename = "set${each.key}"
  content = local.new_files_map[each.key]
}


# for_each accepts a map or a set of strings
module "foo_count" {
  count = length(local.new_files)
  source = "./modules/text_file"
  filename = local.new_files[count.index]
  content = local.new_files_map[local.new_files[count.index]]
}


