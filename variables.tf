variable "api" {
type = string
default = "https://192.168.1.1:8006/api2/json"
}
variable "token_id" {
type = string
sensitive = true
}
variable "token_secret" {
type = string
sensitive = true
}
variable "tls" {
type = bool
default = true
}
variable "node" {
type = string
default = "laurent"
}
variable "storage" {
type = string
default = "local-zfs"
}
variable "pool" {
type = string
default = "DEPLOY-CT"
}
variable "template" {
type = string
default = "local:vztmpl/alpine-3.22-default_20250617_amd64.tar.xz"
}
variable "password" {
type = string
sensitive = true
}

