
# string
variable "filename" {
    type = string
    description = "Name of the file"

    # First validation: check the format
    validation {
        # can returns error as false
        condition     = can(regex("^[a-z0-9]{3,17}.txt$", var.filename))
        error_message = "The filename value must be a valid - between 7 and 21 characters, ending in .txt."
    }

    nullable = false
}

variable "content" {
    type = string
    description = "Content of the file"

    # First validation: check the format
    validation {
        # can returns error as false
        condition     = length(var.content) > 0
        error_message = "The content value must not be empty or null."
    }
}

variable "file_permission" {
    type = string
    description = "Permission for the file (e.g., 0400)"
    default = "0400"
}