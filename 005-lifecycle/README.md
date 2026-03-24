
# Resource Block Lifecycle

https://opentofu.org/docs/language/resources/behavior/#lifecycle-customizations

- enabled
- prevent_destroy (note - cannot run tofu destroy), create_before_destroy
- ignore changes (useful for things like tags)
- replace_triggered_by
- precondition, postcondition

# Data / Ephemeral Block Lifecycle

- enabled, precondition, postcondition

# Module

- enabled


# Provisioners

- Last Resort

https://opentofu.org/docs/language/resources/provisioners/syntax/

- "local-exec" provisioner, "remote-exec" provisioner (SSH / WinRM)
- self object
- 

```terraform
resource "aws_instance" "web" {
  # ...

  provisioner "local-exec" {
    when    = destroy # optional - 
    command = "echo 'Destroy-time provisioner'"
    on_failure = continue # or fail - optional
  }
}
```


