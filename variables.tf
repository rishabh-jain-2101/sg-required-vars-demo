# Every variable is required: no default, and nullable = false so an explicit null is rejected too.

variable "project_name" {
  description = "Project name, lowercase letters, digits and hyphens (3-32 chars)."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9-]{3,32}$", var.project_name))
    error_message = "project_name must be 3-32 chars of lowercase letters, digits or hyphens."
  }
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "instance_count" {
  description = "How many null resources to create (1-5)."
  type        = number
  nullable    = false

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 5 && floor(var.instance_count) == var.instance_count
    error_message = "instance_count must be a whole number from 1 to 5."
  }
}

variable "enable_monitoring" {
  description = "Whether monitoring is enabled."
  type        = bool
  nullable    = false
}

variable "allowed_cidrs" {
  description = "CIDR blocks allowed to connect."
  type        = list(string)
  nullable    = false

  validation {
    condition     = alltrue([for c in var.allowed_cidrs : can(cidrhost(c, 0))])
    error_message = "Every entry in allowed_cidrs must be a valid CIDR block."
  }
}

variable "tags" {
  description = "Tags to attach to the resources."
  type        = map(string)
  nullable    = false
}

variable "network" {
  description = "Network settings."
  type = object({
    vpc_cidr     = string
    subnet_count = number
  })
  nullable = false
}

variable "admin_password" {
  description = "Admin password (sensitive, min 12 chars)."
  type        = string
  sensitive   = true
  nullable    = false

  validation {
    condition     = length(var.admin_password) >= 12
    error_message = "admin_password must be at least 12 characters."
  }
}
