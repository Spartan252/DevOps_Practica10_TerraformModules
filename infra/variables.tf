variable "cloudflare_api_token" {
    type = string
    description = "Token de acceso a Cloudflare"
    sensitive = true
}

variable "cloudflare_account_id" {
    type = string
    description = "ID de la cuenta de Cloudflare"
}

variable "database_name" {
    type = string
    description = "Nombre de la base de datos"
}


variable "project_name" {
    type = string
    description = "Nombre del proyecto"
}

variable "github_owner" {
    type = string
    description = "Dueño del repositorio"
}

variable "github_repo" {
    type = string
    description = "Nombre del repositorio"
}

variable "production_branch" {
    type = string
    description = "Branch de producción"
}

variable "d1_database" {
    type = map(string)
    default = {}
    description = "Bases de datos D1"
}
