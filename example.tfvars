# Sample values. Not named terraform.tfvars on purpose: that file loads automatically,
# which would hide the "required variable" prompts. Use: terraform plan -var-file=example.tfvars
project_name      = "demo-app"
environment       = "dev"
instance_count    = 2
enable_monitoring = true
allowed_cidrs     = ["10.0.0.0/16", "192.168.1.0/24"]
tags = {
  owner = "platform"
  team  = "qa"
}
network = {
  vpc_cidr     = "10.0.0.0/16"
  subnet_count = 3
}
admin_password = "change-me-1234"
