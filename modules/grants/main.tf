resource "snowflake_grant_privileges_to_account_role" "dev_usage" {
  for_each = toset(var.roles_read)

  privileges        = ["USAGE"]
  account_role_name = each.value

  on_account_object {
    object_type = "DATABASE"
    object_name = var.database
  }
}

resource "snowflake_grant_privileges_to_account_role" "bronze_rw" {
  for_each = toset(var.roles_de)

  privileges = [
    "USAGE",
    "CREATE TABLE",
    "CREATE VIEW",
    "CREATE STAGE",
    "CREATE FILE FORMAT"
  ]

  account_role_name = each.value

  on_schema {
    schema_name = "\"${var.database}\".\"BRONZE\""
  }
}

resource "snowflake_grant_privileges_to_account_role" "silver_rw" {
  for_each = toset(concat(var.roles_de, var.roles_ae))

  privileges = [
    "USAGE",
    "CREATE TABLE",
    "CREATE VIEW"
  ]

  account_role_name = each.value

  on_schema {
    schema_name = "\"${var.database}\".\"SILVER\""
  }
}

resource "snowflake_grant_privileges_to_account_role" "gold_usage" {
  for_each = toset(var.roles_ro)

  privileges        = ["USAGE"]
  account_role_name = each.value

  on_schema {
    schema_name = "\"${var.database}\".\"GOLD\""
  }
}

resource "snowflake_grant_privileges_to_account_role" "gold_select" {
  for_each = toset(var.roles_ro)

  privileges        = ["SELECT"]
  account_role_name = each.value

  on_schema_object {
    all {
      object_type_plural = "TABLES"
      in_schema          = "\"${var.database}\".\"GOLD\""
    }
  }
}

resource "snowflake_grant_privileges_to_account_role" "gold_future_select" {
  for_each = toset(var.roles_ro)

  privileges        = ["SELECT"]
  account_role_name = each.value

  on_schema_object {
    future {
      object_type_plural = "TABLES"
      in_schema          = "\"${var.database}\".\"GOLD\""
    }
  }
}