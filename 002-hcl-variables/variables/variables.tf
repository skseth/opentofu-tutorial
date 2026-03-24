# VARIABLES are like parameters
# these can be in any file, but convention is to have them in a variables.tf file

# string
variable "service_name" {
    type = string
    default = "x-forumerr"
    description = "Name of the service"

    # First validation: check the format
    validation {
        # can returns error as false
        condition     = can(regex("^x-[a-z0-9]{8,17}$", var.service_name))
        error_message = "The service_name value must be a valid service name with the correct format (e.g., x-forumex)."
    }

    # Second validation: check for a specific prefix
    validation {
        condition     = startswith(var.service_name, "x-")
        error_message = "The service_name value must start with 'x-'."
    }

    nullable = false
}

# number
variable "service_port" {
    type = number
    default = 8080
}
  
# boolean
variable "is_active" {
    type = bool
    default = true
    nullable = false
}

# any
variable "arbitrary_value" {
    type = any
}


# ephemeral
variable "a_secret" {
    type = string
    ephemeral = true
}

# deprecated
variable "obsolete_parameter" {
    type = string
    deprecated = "Use new_parameter instead"
}

# list of strings
variable "supported_languages" {
    type = list(string)
    default = ["English", "Spanish", "French"]
}


# list of objects
variable "docker_ports" {
  type = list(object({
    internal = number
    external = number
    protocol = string
  }))
  default = [
    {
      internal = 8300
      external = 8300
      protocol = "tcp"
    }
  ]
}

#   # lists
#   supported_languages = ["English", "Spanish", "French"]

#   # tuples (different types)
#   web_server = ["web", 80, true]

#   # sets (unique values)
#   unique_tags = toset(["production", "web", "production"])

#   # maps / objects 

#   person = {
#     name = {
#       first = "John"
#       last  = "Doe"
#     }
#     age  = 52
#   }

# }