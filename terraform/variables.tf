#########################################
# ☁️ Yandex Cloud настройки
#########################################

variable "cloud_id" {
  description = "Идентификатор облака Yandex Cloud"
  type        = string
  sensitive   = true
}

variable "folder_id" {
  description = "Идентификатор каталога в Yandex Cloud"
  type        = string
  sensitive   = true
}

variable "sa_key_file" {
  description = "Путь к JSON-ключу сервисного аккаунта для Terraform"
  type        = string
  sensitive   = true
}

#########################################
# 🌍 Сеть
#########################################

variable "default_zone" { 
  description = "Зона доступности по умолчанию"
  type        = string
  default     = "ru-central1-a"
}

variable "network_name" {
  description = "Имя сети VPC"
  type        = string
  default     = "momo-network"
}

variable "subnet_a_cidr" {
  description = "CIDR подсети A"
  type        = string
  default     = "10.128.0.0/24"
}

#########################################
# ☸️ Kubernetes Cluster
#########################################

variable "cluster_name" {
  description = "Имя Kubernetes кластера"
  type        = string
  default     = "momo-k8s"
}

variable "node_group_name" {
  description = "Имя группы нод Kubernetes"
  type        = string
  default     = "momo-nodes"
}

#########################################
# ⚙️ Настройки Node Group
#########################################

variable "node_count_min" {
  description = "Минимальное количество нод в группе"
  type        = number
  default     = 1
}

variable "node_count_max" {
  description = "Максимальное количество нод в группе"
  type        = number
  default     = 3
}

variable "node_vm_type" {
  description = "Тип виртуальной машины для нод"
  type        = string
  default     = "standard-v2"
}

variable "node_cores" {
  description = "Количество CPU на ноду"
  type        = number
  default     = 2
}

variable "node_memory" {
  description = "Количество памяти (ГБ) на ноду"
  type        = number
  default     = 2
}

variable "node_disk_size" {
  description = "Размер диска (ГБ) на одну ноду"
  type        = number
  default     = 64
}

#########################################
# 🪣 Object Storage
#########################################

variable "static_bucket_name" {
  default = "dbykovski-momo-storage"
}