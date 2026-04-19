terraform {
  required_version = ">= 1.0"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.0"
    }
  }
}

resource "cloudflare_pages_project" "mi_pagina" {
    account_id = var.cloudflare_account_id
    name = var.project_name
    production_branch = "main"

    source = {
        type = "github"
        config = {
            owner                         = var.github_owner
            repo_name                     = var.github_repo
            production_branch             = var.production_branch
            pr_comments_enabled           = true
            production_deployments_enabled = true
            preview_deployment_setting    = "all"
            preview_branch_includes       = ["*"]
            preview_branch_excludes       = null
    }
  }
 
  deployment_configs = {
    production = {
      d1_databases = length(var.d1_databases) > 0 ? { for k, v in var.d1_databases : k => { id = v } } : null
    }
    preview = {
      d1_databases = length(var.d1_databases) > 0 ? { for k, v in var.d1_databases : k => { id = v } } : null
    }
  }
}

