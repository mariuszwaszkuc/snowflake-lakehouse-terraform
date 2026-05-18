resource "snowflake_account_role" "data_engineer" {
  name = "${var.env}_DATA_ENGINEER"
}

resource "snowflake_account_role" "analytics_engineer" {
  name = "${var.env}_ANALYTICS_ENGINEER"
}

resource "snowflake_account_role" "data_scientist" {
  name = "${var.env}_DATA_SCIENTIST"
}

resource "snowflake_account_role" "bi_analyst" {
  name = "${var.env}_BI_ANALYST"
}

resource "snowflake_account_role" "data_platform_admin" {
  name = "${var.env}_DATA_PLATFORM_ADMIN"
}