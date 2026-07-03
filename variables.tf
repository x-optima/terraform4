#variables.tf 

#Публичный SSH-ключ, который для cloud-init. Будет добавлен в список authorized_keys пользователя ВМ
variable "ssh_public_key" {
  type        = string
  description = "Публичный SSH-ключ"
}

#Имя пользователя, которое будет создано в ВМ через cloud-init
variable "vm_user" {
  type    = string
  default = "ubuntu"
}

#Идентификатор облака Yandex Cloud
variable "cloud_id" {
  type = string
}

#Идентификатор каталога (folder) Yandex Cloud
variable "folder_id" {
  type = string
}

#Зона доступности по умолчанию
variable "default_zone" {
  type = string
}

#Путь к JSON-файлу сервисного аккаунта для авторизации Terraform в Yandex Cloud
variable "service_account_key_file" {
  type = string
}

#Семейство образов для виртуальной машины marketing
variable "marketing_image_family" {
  type = string
}

#Семейство образов для виртуальной машины analytics
variable "analytics_image_family" {
  type = string
}

#Флаг HA для MySQL-кластера
#false — один хост, true — два хоста
variable "mysql_ha" {
  description = "Режим высокой доступности MySQL"
  type        = bool
  default     = false
}

#Пароль пользователя базы данных
variable "mysql_user_password" {
  description = "Пароль пользователя app"
  type        = string
  sensitive   = true
}