# 🧩 Outputs для доступа к кластеру Kubernetes

# Идентификатор созданного кластера
output "cluster_id" {
  description = "ID созданного Kubernetes кластера"
  value = yandex_kubernetes_cluster.k8s.id
}

# Команда для получения kubeconfig файла
output "get_kubeconfig" {
  description = "Команда для настройки доступа к кластеру через Yandex CLI"
  value = "yc managed-kubernetes cluster get-credentials ${var.cluster_name} --external --force"
}

# Путь к kubeconfig после выполнения команды (информативно)
output "kubeconfig_path" {
  description = "Путь к kubeconfig файлу"
  value       = "~/.kube/config"
}

# Выводим публичный URL бакета
output "static_bucket_url" {
  description = "Публичный URL для доступа к статическим файлам"
  value       = "https://storage.yandexcloud.net/${yandex_storage_bucket.static.bucket}/"
}