resource "yandex_storage_bucket" "static" {
  bucket        = "dbykovski-momo-storage"
  force_destroy = true

  anonymous_access_flags {
    read = true
    list = false
  }
}

resource "yandex_storage_bucket_grant" "static_public_read" {
  bucket = yandex_storage_bucket.static.bucket

  grant {
    type        = "Group"
    uri         = "http://acs.yandexcloud.net/groups/allUsers"
    permissions = ["READ"]
  }
}