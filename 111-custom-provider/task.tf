# test/main.tf

terraform {
  required_providers {
    taskmanager = {
      source  = "yourorg/taskmanager"
      version = "0.1.0"
    }
  }
}

provider "taskmanager" {
  endpoint = "http://localhost:8080"
  api_key  = "test-api-key"
}

resource "taskmanager_task" "example" {
  title       = "My first managed task"
  description = "Created by Terraform"
  status      = "open"
  priority    = 1
  assignee    = "developer@company.com"
}

output "task_id" {
  value = taskmanager_task.example.id
}