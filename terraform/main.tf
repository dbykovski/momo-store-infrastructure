# 🎛️ main.tf
# Определение минимальных версий Terraform и провайдеров для проекта momo-store.

terraform {
    required_version = ">= 1.5.7"

    required_providers {
        yandex = {
            source  = "yandex-cloud/yandex"
            version = ">= 0.87.0"
        }
    }
}