# DevOps_Practica10_TerraformModules

1- Crea una página con un index y un css
2- Subela a un repo publico en github 
    1-Repo público
    2-Archivos en la raiz
3- Crea otra carpeta para almacenar tu infraestructura de terraform
4.- Crea un archivo para los providers
    1- Agrega el provider de cloudflare
    2- Agrega el token de cloudflare (profile / Api Tokens )
5- Crea la carpeta modules
6- Dentro de la carpeta modules agrega un modulo para tu aplicacion, en el main.tf agrega un objeto tipo "cloudflare_pages_project" 
    1- Configura la aplicación
    2- Configura el source con la información de tu repo git
7- Dentro de la carpeta modules agrega un modulo para tu base de datos, en el main.tf agrega un objeto de tipo "cloudflare_d1_database"
8- Agrega el main principal 
    1- Agrega el modulo de tu aplicación
    2- Agrega el modulo de tu BD
9- Agrega las variables de tus modulos como corresponda
10- Genera un plan
11- Aplica la infraestructura
 


Ejecutar en carpeta infra:
terraform init
terraform plan
terraform apply