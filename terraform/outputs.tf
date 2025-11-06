output "cluster_id" {
  value = yandex_kubernetes_cluster.k8s.id
}

output "get_kubeconfig" {
  value = "yc managed-kubernetes cluster get-credentials ${var.cluster_name} --external --force"
}