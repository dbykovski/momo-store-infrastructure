################################################
# 🧩 Сервисные аккаунты для Kubernetes
# k8s-master-sa — управляет control plane
# k8s-nodes-sa  — используется на worker-нодах
################################################

resource "yandex_iam_service_account" "k8s_master_sa" {
  name        = "k8s-master-sa"
  description = "Service Account for Kubernetes Master components"
}

resource "yandex_iam_service_account" "k8s_nodes_sa" {
  name        = "k8s-nodes-sa"
  description = "Service Account for Kubernetes Node instances"
}

################################################
# 🔐 Назначение IAM-ролей сервисным аккаунтам
################################################

# Роли для master SA
resource "yandex_resourcemanager_folder_iam_member" "k8s_master_sa_roles" {
  for_each = toset([
    "editor",
    "vpc.publicAdmin",
    "container-registry.images.puller",
    "compute.admin"
  ])

  folder_id = var.folder_id
  role      = each.key
  member    = "serviceAccount:${yandex_iam_service_account.k8s_master_sa.id}"
}

# Роли для nodes SA
resource "yandex_resourcemanager_folder_iam_member" "k8s_nodes_sa_roles" {
  for_each = toset([
    "editor",
    "container-registry.images.puller",
    "compute.admin"
  ])

  folder_id = var.folder_id
  role      = each.key
  member    = "serviceAccount:${yandex_iam_service_account.k8s_nodes_sa.id}"
}