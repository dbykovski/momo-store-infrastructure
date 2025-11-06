variable "cloud_id" {}
variable "folder_id" {}
variable "sa_key_file" {}

variable "default_zone" { 
  default = "ru-central1-a"
}

variable "network_name" {
  default = "momo-network"
}

variable "cluster_name" {
  default = "momo-k8s"
}

variable "node_group_name" {
  default = "momo-nodes"
}

variable "node_count_min" {
  default = 1
}

variable "node_count_max" {
  default = 3
}

variable "node_vm_type" {
  default = "standard-v2"
}

variable "node_disk_size" {
  default = 64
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

variable "subnet_a_cidr" {
  default = "10.128.0.0/24"
}

variable "static_bucket_name" {
  default = "dbykovski-momo-storage"
}