@'
variable "cuenta" {
  description = "Identificador de la cuenta AWS"
  type        = string
}

variable "proyecto" {
  description = "Nombre del proyecto"
  type        = string
}

variable "vpc_id" {
  description = "ID de la VPC"
  type        = string
}

variable "tags" {
  description = "Tags globales del proyecto"
  type        = map(string)
  default     = {}
}

variable "ec2_config" {
  description = "Configuración de las instancias EC2"
  type = map(object({
    role_name     = string
    ami           = string
    instance_type = string
    subnet_id     = string
    policy_arn    = string
    policy_arn1   = string
    tagsec2       = map(string)
    root_block_device = object({
      volume_size = number
      volume_type = string
      iops        = number
    })
  }))
}

variable "sg_config" {
  description = "Configuración de los Security Groups"
  type = map(object({
    name                 = string
    description          = string
    vpc_id               = string
    projectsecuritygroup = string
    ingress_rules = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  }))
}

variable "key_name" {
  description = "Nombre del Key Pair en AWS"
  type        = string
}

variable "private_key_path" {
  description = "Ruta local para guardar la llave privada"
  type        = string
}
'@ | Set-Content -LiteralPath "variables.tf" -Encoding UTF8