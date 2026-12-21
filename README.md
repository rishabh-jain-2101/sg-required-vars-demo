# sg-required-vars-demo

A no-cost Terraform module for testing required inputs. It creates only
`null_resource`s (hashicorp/null provider), so plan and apply touch no cloud.

All 8 variables are required: none has a default, and each sets
`nullable = false`, so a missing value or an explicit `null` fails.

| Variable            | Type                                            | Rule                         |
| ------------------- | ----------------------------------------------- | ---------------------------- |
| `project_name`      | `string`                                        | `^[a-z0-9-]{3,32}$`          |
| `environment`       | `string`                                        | `dev`, `staging` or `prod`   |
| `instance_count`    | `number`                                        | whole number, 1-5            |
| `enable_monitoring` | `bool`                                          |                              |
| `allowed_cidrs`     | `list(string)`                                  | each a valid CIDR            |
| `tags`              | `map(string)`                                   |                              |
| `network`           | `object({ vpc_cidr = string, subnet_count = number })` |                       |
| `admin_password`    | `string`, sensitive                             | at least 12 chars            |

## Usage

```sh
terraform init
terraform plan                             # fails: every variable is missing
terraform plan -var-file=example.tfvars    # succeeds
terraform apply -var-file=example.tfvars
```
