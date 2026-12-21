output "resource_ids" {
  description = "IDs of the created null resources."
  value       = null_resource.this[*].id
}

output "resource_names" {
  description = "Names of the created null resources."
  value       = local.names
}

output "summary" {
  description = "The non-sensitive inputs, echoed back."
  value = {
    project_name      = var.project_name
    environment       = var.environment
    instance_count    = var.instance_count
    enable_monitoring = var.enable_monitoring
    allowed_cidrs     = var.allowed_cidrs
    tags              = var.tags
    network           = var.network
  }
}
