module "prod_database" {
  source = "../../modules/database"

  name = "PROD_LAKEHOUSE"
}

module "prod_schemas" {
  source   = "../../modules/schema"
  database = module.prod_database.name

  schemas = ["BRONZE", "SILVER", "GOLD"]
}

module "roles" {
  source = "../../modules/roles"
  env = "PROD"
}

module "grants" {
  source = "../../modules/grants"

  database = module.prod_database.name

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
    module.prod_database,
    module.prod_schemas,
    module.roles
  ]
}