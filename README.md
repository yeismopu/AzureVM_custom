# Azure VM Deployment con Nomenclatura Estricta

Este repositorio contiene código de Terraform para desplegar una Máquina Virtual en Azure controlando de manera explícita el nombre de cada recurso adyacente (NIC, IP Pública, Disco OS, NSG).

## Estructura de Archivos
* `main.tf`: Lógica principal del despliegue.
* `variables.tf`: Definición de variables de entorno y nombres.
* `terraform.tfvars.example`: Plantilla de variables (renombrar a `terraform.tfvars` localmente).