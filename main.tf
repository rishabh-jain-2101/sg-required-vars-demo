locals {
  names = [for i in range(var.instance_count) : "${var.project_name}-${var.environment}-${i}"]
}

resource "null_resource" "this" {
  count = var.instance_count

  triggers = {
    name                = local.names[count.index]
    enable_monitoring   = tostring(var.enable_monitoring)
    allowed_cidrs       = jsonencode(var.allowed_cidrs)
    tags                = jsonencode(var.tags)
    network             = jsonencode(var.network)
    admin_password_hash = sha256(var.admin_password)
  }
}
