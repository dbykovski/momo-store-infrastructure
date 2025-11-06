######################################################
# ☁️ Static Bucket for Momo Store
# Хранит изображения и статические файлы приложения.
######################################################

resource "yandex_storage_bucket" "static" {
  bucket        = "dbykovski-momo-storage"
  force_destroy = true

  # Разрешаем только публичное чтение (без листинга содержимого)
  anonymous_access_flags {
    read = true
    list = false
  }
}

#########################################
# 📦 Загрузка изображений из ./images
#########################################

locals {
  image_files = fileset("${path.module}/images", "*")
}

# Создаём объект для каждого файла
resource "yandex_storage_object" "images" {
  for_each = { for f in local.image_files : f => f }

  bucket = yandex_storage_bucket.static.bucket
  key    = each.value
  source = "${path.module}/images/${each.value}"
  acl    = "public-read"
}