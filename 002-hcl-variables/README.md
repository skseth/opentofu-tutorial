
# Types
- strings, numbers, 

# Locals

Immutable, can only be assigned once

# Variables (Think function parameter definition)

# tfvars & other sources (think function parameter values)

Provides values for variables.

Order of precedence (lowest to highest)
- Default values defined in variables.tf files.
- Environment variables (e.g., TF_VAR_name).
- terraform.tfvars (and terraform.tfvars.json).
- Any *.auto.tfvars (and *.auto.tfvars.json) files, in alphabetical order.
- Command-line arguments using -var or -var-file flags

# Outputs (Think return values)

Outputs are printed at the end of tofu plan / apply

# sensitive & ephemeral values (never persisted, directly or indirectly)

sensitive - stored in state, but not printed
ephemeral - never stored in state, has to be passed in every time

# Some key functions


Try tofu console to experiment
e.g. 

```shell
tofu shell

ephemeralasnull(a_secret)
```

SEE: https://opentofu.org/docs/language/functions for a full list

