variable "location" {
  type    = string
  default = "East US"
}
variable "resource_group_name" {
  type    = string
  default = "rg-azure-tomcat"
}
variable "app_name" {
  type = string
}
variable "app_service_plan_name" {
  type    = string
  default = "asp-azure-tomcat"
}
