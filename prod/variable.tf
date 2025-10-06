variable "rg" {}
variable "stg_config" {
  description= "Remaining values of storag account"
  type = map(object({
    account_replication_type=string
    account_tier=string
  }))
}