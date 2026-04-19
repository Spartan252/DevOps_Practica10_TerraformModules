variable "cloudflare_account_id" {
    type = string
    description = "ID de la cuenta de Cloudflare"
}

variable "project_name" {
    type = string
    description = "Nombre del proyecto"
}

variable "github_owner" {
    type = string
    description = "Owner de GitHub"
}

variable "github_repo" {
    type = string
    description = "Repo de GitHub"
}

variable "production_branch" {
    type = string
    description = "Branch de producción"
}

variable "d1_databases" {
    type = map(string)
    default = {}
    description = "Bases de datos D1"
}