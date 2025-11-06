# 🗄️ backend.tf
# Хранение состояния Terraform в Object Storage (S3) Яндекс Облака.
# Доступы (AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY) берутся из переменных окружения.
# При локальном запуске экспортируются вручную.
# При запуске из GitLab CI/CD — задаются как Variables в настройках проекта.

terraform {
  backend "s3" {
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }

    bucket = "terraform-state-dbykovski"
    key    = "terraform.tfstate"
    region = "ru-central1"

    skip_region_validation     = true
    skip_credentials_validation = true
    skip_requesting_account_id = true
  }
}