# ☁️ Идентификаторы Yandex Cloud
cloud_id     = "b1gccca4p7llgi9lr4u1"
folder_id    = "b1g3u2s1gcaabjf5dfp4"
sa_key_file  = "key.json"

# 🌍 Зона и сеть
default_zone      = "ru-central1-a"
network_name      = "momo-network"
subnet_a_cidr     = "10.128.0.0/24"

# ☸️ Kubernetes Cluster
cluster_name      = "momo-k8s"
node_group_name   = "momo-nodes"

# ⚙️ Node Group конфигурация
node_count_min    = 1
node_count_max    = 3
node_vm_type      = "standard-v2"
node_cores        = 2
node_memory       = 2
node_disk_size    = 64

# 🪣 Object Storage (S3)
static_bucket_name= "dbykovski-momo-storage"