


output "service_name" {
  value = var.service_name
}

output "ownerport" {
  value = var.service_port
}

output "active" {
  value = "${var.is_active ? "Active" : "Inactive"}"
}

# output "null_description" {
#   value = var.description == null ? "No description provided" : local.description
# }

# output "languages" {
#   value = [for s in local.supported_languages : upper(s)]
# }

# output "person" {
#   value = "${local.person.name.first} ${local.person.name.last} is ${local.person.age} years old."
# }

# output "unique_tags" {
#   value = local.unique_tags
# }

# output "parameter_one" {
#   value = var.parameter_one
# }

# # output "parameter_two" {
# #   value = var.parameter_two
# # }