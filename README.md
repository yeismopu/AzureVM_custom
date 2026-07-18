# Despliegue de Máquina Virtual Personalizada en Azure con Terraform

Este repositorio contiene la infraestructura como código (IaC) para desplegar una Máquina Virtual Linux personalizada en Azure. La configuración está diseñada para integrarse con recursos preexistentes (Red, Seguridad y Respaldo) ubicados en múltiples Grupos de Recursos (Resource Groups).

---

## 📋 Prerrequisitos

Antes de comenzar, asegúrate de tener instalado lo siguiente en tu máquina local:
* [Terraform](https://www.terraform.io/downloads) (Versión v1.0.0 o superior)
* [Azure CLI](https://learn.microsoft.com/es-es/cli/azure/install-azure-cli)

---

## 🚀 Paso a Paso para el Despliegue

Sigue estos pasos en orden desde tu terminal para realizar el despliegue correctamente:

### 1. Autenticación en Azure
Lo primero que debes hacer es iniciar sesión en tu cuenta de Azure. Ejecuta el siguiente comando: 

az login

Esto abrirá una ventana en tu navegador web para que introduzcas tus credenciales de Azure.
Si manejas múltiples suscripciones dentro de tu cuenta, asegúrate de seleccionar la correcta usando su ID: 

az account set --subscription "TU_SUBSCRIPTION_ID"

### 2. Configuración de Variables Locales
Por motivos de seguridad, las credenciales, contraseñas y configuraciones específicas de tu entorno no se suben al repositorio. Debes crear tu propio archivo de variables físicas:

Duplica el archivo de ejemplo ejecutando:

cp terraform.tfvars.example terraform.tfvars

Abre el nuevo archivo terraform.tfvars con tu editor de texto favorito y rellena los campos con tus datos reales (IDs de suscripción, nombres de recursos existentes, contraseñas, etc.).

### 3. Inicializar Terraform
Descarga los proveedores de nube necesarios (en este caso, el proveedor azurerm de HashiCorp) e inicializa el entorno de trabajo:

terraform init

### 4. Formatear y Validar el Código (Recomendado)
Asegúrate de que el código no tenga errores de dedo o problemas de sintaxis, y mantenga el estándar de formato oficial:

terraform fmt
terraform validate

### 5. Planificación del Despliegue
Antes de realizar cualquier modificación real en la nube de Azure, genera un plan de ejecución para revisar exactamente qué acciones va a tomar Terraform (qué va a crear o qué va a leer):

terraform plan

Revisa detalladamente la salida en la terminal. Notarás que los componentes existentes (como la VNet, el NSG o la política de backup) se leerán de forma segura como data sources y solo se planificará la creación de los recursos nuevos de la VM.

### 6. Aplicar los Cambios
Si el plan de ejecución es correcto y se ve coherente con lo que necesitas, ejecuta el comando para iniciar la creación de la infraestructura en Azure:

terraform apply

Cuando la terminal detenga el proceso y te pregunte Enter a value:, escribe yes para confirmar y dejar que termine el despliegue.

### 🧹 Limpieza de Recursos (Destrucción)
Si en algún momento deseas eliminar por completo la máquina virtual y los elementos locales asociados creados por este script (sin afectar en absoluto a la red, subnets ni a los componentes de seguridad heredados que se leyeron como data)[cite: 1], ejecuta en tu consola:

terraform destroy