resource "snowflake_warehouse" "dev_wh" {
  name           = "WH_DEV"
  warehouse_size = "XSMALL"
  auto_suspend   = 60
  auto_resume    = true
}