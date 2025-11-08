# 🏗️ Momo Store Infrastructure

Инфраструктура для учебного проекта **Momo Store** — пельменной по курсу *"DevOps для эксплуатации и разработки"*.  
Проект демонстрирует применение **Terraform, GitLab CI, Helm и GitOps-подхода** при развёртывании приложения в **Яндекс Облаке**.

---

## ☁️ Архитектура инфраструктуры

Инфраструктура создаётся полностью с помощью **Terraform** и включает:

| Компонент | Назначение |
|------------|------------|
| **VPC (сеть + подсеть)** | Виртуальная частная сеть для компонентов Kubernetes |
| **Service Accounts (2)** | Отдельные сервисные аккаунты для master и worker-нод |
| **IAM роли** | Доступ к VPC, Compute, Registry и управлению кластером |
| **Kubernetes Cluster** | Managed Service for Kubernetes (STABLE release channel) |
| **Node Group** | Группа нод с авто-масштабированием (1–3 ноды) |
| **S3 Bucket** | Object Storage для хранения изображений и Terraform state |
| **Static Upload** | Автоматическая загрузка файлов из `./images` в бакет |
| **Outputs** | Команда для получения kubeconfig через `yc` CLI |

---

## ⚙️ Стек технологий

- **Terraform** — инфраструктура как код  
- **Yandex Cloud** — облачная платформа (Managed K8s, Object Storage, IAM)  

---

## 📦 Структура репозитория
```
momo-store-infrastructure/
├── backend.tf # Настройки удалённого хранения state в Object Storage
├── main.tf # Определение провайдеров Terraform
├── providers.tf # Подключение Yandex Cloud провайдера
├── variables.tf # Переменные Terraform
├── terraform.tfvars # Значения переменных
├── network.tf # Создание VPC и подсети
├── service_accounts.tf # Сервисные аккаунты и IAM роли
├── k8s.tf # Создание Kubernetes кластера и node group
├── static-backet.tf # Создание S3-бакета и загрузка изображений
├── outputs.tf # Вывод полезных данных и команд
└── images/ # Локальные файлы для загрузки в Object Storage
```

---


---

## 🚀 Развёртывание инфраструктуры

### 1. Подготовка окружения

1. Установить зависимости (Устанавливаем утилиты yc, [`terraform`](https://developer.hashicorp.com/terraform/install)):

   ```bash
   curl https://storage.yandexcloud.net/yandexcloud-yc/install.sh | bash source ~/.bashrc
   
   wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
   
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
   
   sudo apt update && sudo apt install terraform
   ```
2. Аутентифицироваться в Яндекс.Облаке:

   ```bash
   yc init
   ```
3. Скачать JSON-ключ сервисного аккаунта и сохранить как `key.json` в корень проекта.

> ⚠️ Файл `key.json` добавлен в `.gitignore`.

---

### 2. Подготовка доступа к Object Storage (S3 backend)

Terraform хранит состояние (`terraform.tfstate`) в **Object Storage (S3)**.
Для доступа нужно создать **статические ключи** в [Yandex Cloud → Сервисные аккаунты → Ключи доступа](https://console.cloud.yandex.ru/cloud?section=service-accounts).

После создания ключей выполните команды:

```bash
export AWS_ACCESS_KEY_ID="<идентификатор_ключа>"
export AWS_SECRET_ACCESS_KEY="<секретный_ключ>"
```

Эти переменные обеспечивают доступ Terraform к S3-хранилищу и backend'у,
определённому в `backend.tf`.

---

### 3. Инициализация Terraform

Terraform использует **S3-бэкенд** в Object Storage для хранения состояния (`terraform.tfstate`).

```bash
terraform init
terraform plan
terraform apply
```

После успешного создания инфраструктуры Terraform выведет:

```bash
Outputs:

cluster_id = "cat9quf4qv9m8fr********"
```
---

## 🧩 Переменные Terraform

| Переменная           | Описание                              | Default                  |
| -------------------- | ------------------------------------- | ------------------------ |
| `cloud_id`           | ID облака Yandex Cloud                | —                        |
| `folder_id`          | ID каталога                           | —                        |
| `sa_key_file`        | Путь к JSON-ключу сервисного аккаунта | —                        |
| `default_zone`       | Зона размещения ресурсов              | `ru-central1-a`          |
| `network_name`       | Имя VPC сети                          | `momo-network`           |
| `subnet_a_cidr`      | CIDR подсети                          | `10.128.0.0/24`          |
| `cluster_name`       | Имя Kubernetes кластера               | `momo-k8s`               |
| `node_group_name`    | Имя группы нод                        | `momo-nodes`             |
| `node_vm_type`       | Тип ВМ для нод                        | `standard-v2`            |
| `node_cores`         | Количество CPU на ноду                | `2`                      |
| `node_memory`        | Количество памяти (ГБ)                | `2`                      |
| `node_disk_size`     | Размер диска (ГБ)                     | `64`                     |
| `node_count_min`     | Минимум нод                           | `1`                      |
| `node_count_max`     | Максимум нод                          | `3`                      |
| `static_bucket_name` | Имя Object Storage бакета             | `dbykovski-momo-storage` |

---

## 🪣 Object Storage

После выполнения `terraform apply` создаётся публичный бакет
`https://storage.yandexcloud.net/dbykovski-momo-storage/`,
куда автоматически загружаются файлы из папки `./images`.

Права доступа:

* ✅ чтение — публичное
* 🚫 листинг содержимого — запрещён

---

## ☸️ Kubernetes Cluster

* Тип: **Managed Service for Kubernetes**
* Release Channel: **STABLE**
* Master — публичный доступ
* Node Group:

  * Автомасштабирование: 1–3 ноды
  * Тип: `standard-v2`
  * 2 CPU, 2 GB RAM, 64 GB HDD
* Автоматически создаются:

  * Service Accounts для Master и Nodes
  * IAM роли (`editor`, `compute.admin`, `container-registry.images.puller`, `vpc.publicAdmin`)

---

## 🔐 Безопасность

* JSON-ключ сервисного аккаунта **не хранится в Git**, путь задаётся переменной `sa_key_file`
* Доступы к Terraform backend через IAM и GitLab CI/CD Variables (если автоматизация)
* Object Storage настроен на публичное чтение только статических файлов

---

## 📘 Полезные команды

```bash
# Проверить текущее состояние
terraform state list

# Удалить инфраструктуру
terraform destroy

# Получить kubeconfig повторно
yc managed-kubernetes cluster get-credentials momo-k8s --external --force
```

---

## 🌐 Проверка результата

После успешного развёртывания инфраструктуры и деплоя приложения  
проект доступен по адресу:  
🔗 **[https://momo.dbykovski.ru](https://momo.dbykovski.ru)**

---

## 👨‍💻 Автор

- **Дмитрий Быковский**, std-ext-019-01  
- Проект по курсу *«DevOps для эксплуатации и разработки»*  
- Ноябрь 2025