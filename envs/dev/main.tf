module "dev_database" {
  source = "../../modules/database"

  name = "DEV_LAKEHOUSE"
}

module "dev_schemas" {
  source   = "../../modules/schema"
  database = module.dev_database.name
  schemas = ["BRONZE", "SILVER", "GOLD"]
}

module "roles" {
  source = "../../modules/roles"
  env = "DEV"
}

module "grants" {
  source = "../../modules/grants"

  database = module.dev_database.name

  roles_read = [module.roles.data_engineer]

  roles_de = [
    module.roles.data_engineer
  ]

  roles_ae = [
    module.roles.analytics_engineer
  ]

  roles_ro = [
    module.roles.data_scientist,
    module.roles.bi_analyst
  ]

  depends_on = [
    module.dev_database,
    module.dev_schemas,
    module.roles
  ]
}