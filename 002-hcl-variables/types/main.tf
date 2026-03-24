
locals {
  # string
  service_name = "forum"
  owner        = "Community Team"

  # number
  service_port = 8080

  # boolean
  is_active = true

  # null
  description = null

  # lists
  supported_languages = ["English", "Spanish", "French"]

  # tuples (different types)
  web_server = ["web", 80, true]

  # sets (unique values)
  unique_tags = toset(["production", "web", "production"])

  # maps / objects 

  person = {
    name = {
      first = "John"
      last  = "Doe"
    }
    age  = 52
  }

}

output "service_name" {
  value = local.service_name
}

output "ownerport" {
  value = "${local.owner}${local.service_port}"
}

output "active" {
  value = "${local.is_active ? "Active" : "Inactive"}"
}

output "null_description" {
  value = local.description == null ? "No description provided" : local.description
}

output "languages" {
  value = [for s in local.supported_languages : upper(s)]
}

output "person" {
  value = "${local.person.name.first} ${local.person.name.last} is ${local.person.age} years old."
}

output "unique_tags" {
  value = local.unique_tags
}

output "parameter_one" {
  value = var.parameter_one
}

# output "parameter_two" {
#   value = var.parameter_two
# }