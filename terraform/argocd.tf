resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "5.46.8"          # проверенная стабильная версия
  namespace  = "argocd"

  create_namespace = true

  values = [
    file("${path.module}/argo-values.yaml")
  ]

  depends_on = [
    yandex_kubernetes_cluster.k8s,
    yandex_kubernetes_node_group.default
  ]
}