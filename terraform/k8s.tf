# 🧩 Managed Kubernetes Cluster (Yandex Cloud)
resource "yandex_kubernetes_cluster" "k8s" {
  name       = var.cluster_name
  network_id = yandex_vpc_network.this.id
  description = "Managed Kubernetes cluster for momo-store"

  master {
    zonal {
      zone      = var.default_zone
      subnet_id = yandex_vpc_subnet.subnet-a.id
    }

    public_ip = true
  }

  service_account_id      = yandex_iam_service_account.k8s_master_sa.id
  node_service_account_id = yandex_iam_service_account.k8s_nodes_sa.id

  release_channel = "STABLE"

  depends_on = [
    yandex_resourcemanager_folder_iam_member.k8s_master_sa_roles,
    yandex_resourcemanager_folder_iam_member.k8s_nodes_sa_roles
  ]
}

# ⚙️ Node Group — управляемые worker-ноды
resource "yandex_kubernetes_node_group" "default" {
  cluster_id = yandex_kubernetes_cluster.k8s.id
  name       = var.node_group_name

  scale_policy {
    auto_scale {
      min     = var.node_count_min
      max     = var.node_count_max
      initial = 1
    }
  }

  allocation_policy {
    location { zone = var.default_zone }
  }

  instance_template {
    platform_id = var.node_vm_type

    resources {
      memory = 4
      cores  = 2
    }

    boot_disk {
      size = var.node_disk_size
      type = "network-hdd"
    }

    network_interface {
      subnet_ids = [yandex_vpc_subnet.subnet-a.id]
      nat        = true
    }
  }
}