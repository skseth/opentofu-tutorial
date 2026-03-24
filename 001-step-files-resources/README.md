
# OpenTofu vs Terraform

....

# Basic Flow

tofu init
tofu plan
tofu apply
tofu destroy


# Playing around

- edit existing.txt
- edit foo.txt
- delete foo.txt
- play around with terraform state list
- try targeted destroy and create
- tofu apply -replace ...

# More Commands

tofu refresh (implicit refresh)
tofu state list
tofu providers schema
tofu validate
tofu console
tofu fmt
tofu -chdir=environments/production apply
tofu -install-autocomplete

# Key Concepts

- resources - referring to resources. resource type, resource provider
- data sources - data source provider
- dependencies between resources
- variables
- backend
- provider
- terraform state

# More on state

desired state
current state (terraform)
current state (real world)

locking of state (tofu force-unlock)

tofu apply makes current state (real world), match desired state. It does an implicit refresh, which you can suppress if you want

tofu refresh only updates current state (terraform)

We will store current state (terraform) in Ceph, on a dedicated bucket. Each app will have its own "folder". Bucket needs to be protected by some security as tfstate can contain confidential items. 

# Graphing the state

tofu graph | dot -Tsvg > graph.svg