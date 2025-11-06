# ☁️ providers.tf
# Конфигурация провайдера Yandex Cloud.
# Авторизация выполняется через сервисный аккаунт (JSON-ключ),
# путь к которому задаётся в переменной sa_key_file (не хранится в Git).

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.default_zone
  service_account_key_file = var.sa_key_file
}