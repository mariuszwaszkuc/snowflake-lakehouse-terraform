# 📘 Terraform Snowflake Lakehouse Infrastructure

This repository contains a Terraform-based infrastructure setup for Snowflake, designed to implement a scalable **medallion architecture (Bronze / Silver / Gold)** with role-based access control (RBAC), separated environments, and compute governance.

---

## 🏗️ Architecture Overview

The infrastructure is organized into modular components:

- **Databases**: environment-specific Snowflake databases (DEV / TEST / PROD)
- **Schemas**: Medallion layers:
  - Bronze (raw ingestion layer)
  - Silver (cleaned / transformed data)
  - Gold (analytics / reporting layer)
- **Roles (RBAC)**:
  - Data Engineers (write access to Bronze/Silver)
  - Analytics Engineers (transformation access)
  - Data Scientists (read + analytical access)
  - BI Analysts (read-only access)
  - Platform Admin (full control)
- **Grants**:
  - Privileges are assigned declaratively using Terraform
  - Includes schema-level and future object grants
- **Warehouses (Compute)**:
  - Environment-specific compute resources
  - Configurable sizing and scaling policies


snowflake-terraform/
│
├── modules/
│   ├── database/
│   ├── schema/
│   ├── roles/
│   ├── grants/
│   └── warehouses/
│
├── envs/
│   ├── dev/
│   ├── test/
│   └── prod/
│
├── global/
│   ├── roles.tf
│   ├── warehouses.tf
│   └── provider.tf
│
├── variables.tf
├── outputs.tf
└── README.md



---

## 🌍 Environments

Each environment is fully isolated:

- `dev/` – development environment
- `test/` – integration/testing environment
- `prod/` – production environment

Each environment defines:
- Snowflake provider configuration
- Module instantiation
- Environment-specific variables

---

## 🔐 Security Model (RBAC)

Access is managed using a least-privilege model:

- Roles are prefixed per environment (e.g., `DEV_DATA_ENGINEER`)
- Permissions are granted at:
  - Database level
  - Schema level
  - Object level (tables, views)
- No manual Snowflake grants are required or recommended

---

## ⚙️ Terraform Modules

The project is structured into reusable modules:

- `modules/database` – database creation per environment
- `modules/schema` – medallion schema provisioning
- `modules/roles` – Snowflake account roles
- `modules/grants` – privilege management (RBAC layer)
- `modules/warehouse` – compute resources (if enabled)

---

## 🚀 Key Design Principles

- **Infrastructure as Code (IaC)** – Snowflake fully managed via Terraform
- **Immutable resources** – avoid renaming objects; create new versions instead
- **Declarative permissions** – no manual GRANT/REVOKE operations
- **Environment isolation** – DEV / TEST / PROD separation
- **Least privilege access model**
- **Reproducibility** – identical environments can be recreated via Terraform

---

## ⚠️ Important Notes

- Renaming Snowflake objects (databases, roles, warehouses) triggers destroy/create behavior in Terraform.
- Manual changes in Snowflake UI may cause state drift.
- Terraform state must remain the single source of truth.
- Always run `terraform plan` before applying changes.

---

## 🛠️ Usage

```bash
terraform init
terraform plan
terraform apply


--GRANT ROLE ACCOUNTADMIN TO USER terraform_user;


--sudo apt  install direnv 