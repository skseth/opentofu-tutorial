resource "local_file" "app_config_file" {
  content  = <<-EOT
    DATABASE_HOST = "postgres.database.svc.cluster.local"
    DATABASE_PORT = "5432"
    LOG_LEVEL = "info"
  EOT
  filename = "${path.module}/kustomize/base/app-settings.env"
}

