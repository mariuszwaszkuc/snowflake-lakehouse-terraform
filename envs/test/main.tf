module "test_database" {
  source = "../../modules/database"

  name = "TEST_LAKEHOUSE"
}

module "test_schemas" {
  source   = "../../modules/schema"
  database = module.test_database.name

  schemas = ["BRONZE", "SILVER", "GOLD"]
}

module "roles" {
  source = "../../modules/roles"
  env = "TEST"
}

module "grants" {
  source = "../../modules/grants"

  database = module.test_database.name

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
    module.test_database,
    module.test_schemas,
    module.roles
  ]
}