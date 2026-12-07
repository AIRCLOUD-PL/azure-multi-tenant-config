# Complete example with all features
module "example" {
  source = "../.."

  environment      = "prod"
  project_name     = "sample-app"
  location         = "West Europe"
  organization     = "aircloud"
  created_by       = "Terraform"
  cost_center      = "IT-Platform"
  owner            = "Platform Team"
  compliance_level = "High"

  tenant_id = "primary"
  tenant_configurations = {
    primary = {
      display_name = "Primary Tenant"
      domain_name  = "example.onmicrosoft.com"
      subscriptions = [
        {
          subscription_id = "00000000-0000-0000-0000-000000000000"
          name            = "prod-subscription"
          role            = "owner"
        }
      ]
      custom_settings = {
        security = {
          purge_protection = true
        }
      }
    }
  }

  environment_overrides = {
    cost_optimization = {
      backup_retention_days = 180
    }
  }

  additional_tags = {
    Department = "Engineering"
  }

  log_analytics_workspace_id = null
  hub_virtual_network_id     = null
  dns_servers                = []
  key_vault_id               = null
  managed_identity_id        = null
  action_group_id            = null
  enable_monitoring          = true
  recovery_services_vault_id = null
  private_dns_zones          = {}
}
