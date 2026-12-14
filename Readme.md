

# Terraform — Infrastructure as Code (IaC)

![Terraform](https://img.shields.io/badge/Terraform-IaC-844FBA?logo=terraform)
![Infrastructure](https://img.shields.io/badge/Infrastructure-Automation-blue)
![Cloud](https://img.shields.io/badge/Cloud-AWS%20%7C%20Azure%20%7C%20GCP-orange)

A comprehensive repository documenting Terraform fundamentals, configuration, infrastructure provisioning, state management, modules, automation, and real-world Infrastructure as Code practices.

---

## Table of Contents

- [Introduction](#introduction)
- [What Is Infrastructure as Code](#what-is-infrastructure-as-code)
- [Why Terraform](#why-terraform)
- [Terraform Architecture](#terraform-architecture)
- [Terraform Workflow](#terraform-workflow)
- [Installation](#installation)
- [Terraform CLI Commands](#terraform-cli-commands)
- [Terraform Configuration Language](#terraform-configuration-language)
- [Terraform Project Structure](#terraform-project-structure)
- [Providers](#providers)
- [Resources](#resources)
- [Data Sources](#data-sources)
- [Variables](#variables)
- [Outputs](#outputs)
- [Locals](#locals)
- [Terraform Functions](#terraform-functions)
- [Expressions and Operators](#expressions-and-operators)
- [Meta-Arguments](#meta-arguments)
- [Resource Dependencies](#resource-dependencies)
- [Terraform State](#terraform-state)
- [State Management](#state-management)
- [Remote Backends](#remote-backends)
- [State Locking](#state-locking)
- [Terraform Modules](#terraform-modules)
- [Module Sources](#module-sources)
- [Terraform Workspaces](#terraform-workspaces)
- [Lifecycle Management](#lifecycle-management)
- [Provisioners](#provisioners)
- [Terraform Import](#terraform-import)
- [Terraform Refresh and Drift](#terraform-refresh-and-drift)
- [Terraform Graph](#terraform-graph)
- [Terraform Formatting and Validation](#terraform-formatting-and-validation)
- [Terraform Security](#terraform-security)
- [Terraform Secrets Management](#terraform-secrets-management)
- [Terraform Testing](#terraform-testing)
- [Terraform Debugging](#terraform-debugging)
- [Terraform CI/CD](#terraform-cicd)
- [Terraform Environment Management](#terraform-environment-management)
- [Terraform Best Practices](#terraform-best-practices)
- [Terraform vs Other IaC Tools](#terraform-vs-other-iac-tools)
- [Important Terraform Files](#important-terraform-files)
- [Common Errors](#common-errors)
- [Learning Roadmap](#learning-roadmap)
- [Official Documentation](#official-documentation)
- [Production State Operations](#production-state-operations)
- [State Recovery and Disaster Recovery](#state-recovery-and-disaster-recovery)
- [Locking, Concurrency, and Stale Locks](#locking-concurrency-and-stale-locks)
- [Plan Interpretation and Replacement Decisions](#plan-interpretation-and-replacement-decisions)
- [Safe Refactoring and Resource Address Changes](#safe-refactoring-and-resource-address-changes)
- [Importing Existing Infrastructure](#importing-existing-infrastructure)
- [Module Design for Teams](#module-design-for-teams)
- [Production CI/CD and Identity](#production-cicd-and-identity)
- [Multi-Environment and Multi-Account Design](#multi-environment-and-multi-account-design)
- [Drift, Partial Applies, and Failure Handling](#drift-partial-applies-and-failure-handling)
- [Production Change Management and Rollback](#production-change-management-and-rollback)
- [Terraform AWS Production Patterns](#terraform-aws-production-patterns)
- [Senior-Level Scenario Playbook](#senior-level-scenario-playbook)
- [Hands-On Lab Checklist](#hands-on-lab-checklist)
- [4+ Years Interview Readiness Checklist](#4-years-interview-readiness-checklist)

---

# Introduction

Terraform is an Infrastructure as Code (IaC) tool developed by HashiCorp.

It allows engineers to define, provision, manage, and modify infrastructure using declarative configuration files.

Terraform supports multiple infrastructure providers, including:

- Amazon Web Services (AWS)
- Microsoft Azure
- Google Cloud Platform (GCP)
- Kubernetes
- VMware
- GitHub
- Datadog
- Cloudflare

Terraform enables infrastructure management through version-controlled configuration rather than manually creating resources through cloud consoles.

---

# What Is Infrastructure as Code?

Infrastructure as Code is the practice of managing infrastructure through machine-readable configuration files.

Instead of manually creating:

- Virtual machines
- Networks
- Subnets
- Load balancers
- Databases
- Storage
- Security rules

Infrastructure is defined in code and managed through automation.

### Benefits

- Infrastructure consistency
- Repeatable deployments
- Version control
- Automation
- Reduced manual errors
- Infrastructure reproducibility
- Disaster recovery
- Change tracking
- Collaboration
- Infrastructure review through pull requests

### Types of IaC

| Approach | Description |
|---|---|
| Declarative | Define the desired final state |
| Imperative | Define the sequence of commands to execute |

Terraform primarily follows a declarative approach.

---

# Why Terraform?

Terraform provides:

- Multi-cloud infrastructure management
- Declarative configuration
- Infrastructure dependency management
- State tracking
- Execution planning
- Infrastructure automation
- Reusable modules
- Version-controlled infrastructure
- Provider ecosystem
- Integration with CI/CD pipelines

Terraform does not require infrastructure to be managed through a specific cloud provider's console.

---

# Terraform Architecture

Terraform consists of several important components.

## Terraform CLI

The command-line interface used to initialize, validate, plan, apply, and manage infrastructure.

## Terraform Core

Responsible for:

- Reading configuration
- Evaluating expressions
- Building dependency graphs
- Comparing desired and tracked infrastructure
- Generating execution plans
- Coordinating resource operations
- Managing state interactions

## Providers

Plugins that communicate with infrastructure platforms and APIs.

Examples:

- AWS provider
- Azure provider
- Google provider
- Kubernetes provider

## Resources

Infrastructure objects managed by Terraform.

Examples:

- EC2 instances
- VPCs
- S3 buckets
- Azure virtual machines
- Kubernetes deployments

## State

Terraform's record of managed infrastructure and resource identities.

## Configuration

The HCL files defining the desired infrastructure.

---

# Terraform Workflow

The standard Terraform workflow is:

```text
Write Configuration
        |
        v
terraform init
        |
        v
terraform fmt
        |
        v
terraform validate
        |
        v
terraform plan
        |
        v
Review Changes
        |
        v
terraform apply
        |
        v
Infrastructure Provisioned
        |
        v
Monitor and Manage
```

### 1. Write

Create Terraform configuration files.

### 2. Initialize

Download providers and modules and initialize the working directory.

### 3. Format

Standardize HCL formatting.

### 4. Validate

Check configuration syntax and internal consistency.

### 5. Plan

Preview proposed infrastructure changes.

### 6. Apply

Execute the approved changes.

### 7. Monitor

Observe infrastructure, detect drift, and manage future changes.

---

# Installation

Install Terraform from:

https://developer.hashicorp.com/terraform/install

Verify installation:

```bash
terraform version
```

Check available commands:

```bash
terraform
```

---

# Terraform CLI Commands

| Command | Purpose |
|---|---|
| `terraform version` | Display Terraform version |
| `terraform init` | Initialize working directory |
| `terraform fmt` | Format configuration |
| `terraform fmt -recursive` | Format files recursively |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure changes |
| `terraform apply` | Apply infrastructure changes |
| `terraform apply -auto-approve` | Apply without interactive approval |
| `terraform destroy` | Destroy managed infrastructure |
| `terraform output` | Display outputs |
| `terraform output -json` | Display outputs as JSON |
| `terraform show` | Inspect state or plan |
| `terraform state list` | List tracked resources |
| `terraform state show RESOURCE` | Inspect a tracked resource |
| `terraform state mv` | Move resource addresses |
| `terraform state rm` | Remove tracking from state |
| `terraform import` | Import existing resources into state |
| `terraform providers` | Display provider requirements |
| `terraform graph` | Generate dependency graph |
| `terraform console` | Interactive expression evaluation |
| `terraform workspace list` | List workspaces |
| `terraform workspace new NAME` | Create workspace |
| `terraform workspace select NAME` | Select workspace |
| `terraform force-unlock ID` | Unlock state after confirming a stale lock |
| `terraform test` | Run Terraform tests |
| `terraform plan -refresh-only` | Preview state synchronization |
| `terraform apply -refresh-only` | Synchronize state without intended configuration changes |

---

# Terraform Configuration Language

Terraform uses HashiCorp Configuration Language (HCL).

Example:

```hcl
resource "aws_instance" "web" {
  ami           = "ami-xxxxxxxx"
  instance_type = "t3.micro"

  tags = {
    Name = "web-server"
  }
}
```

HCL supports:

- Blocks
- Arguments
- Expressions
- Variables
- Functions
- Collections
- Conditional expressions
- Iteration
- Dependencies
- Dynamic configuration

## Block Structure

```hcl
resource "aws_instance" "web" {
  instance_type = "t3.micro"
}
```

| Component | Meaning |
|---|---|
| `resource` | Block type |
| `aws_instance` | Resource type |
| `web` | Local resource name |
| `instance_type` | Argument |
| `"t3.micro"` | Argument value |

The local resource name is chosen by the author. The provider-defined resource type determines what kind of object Terraform manages.

---

# Terraform Project Structure

A typical Terraform project:

```text
terraform-project/
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── locals.tf
├── versions.tf
├── backend.tf
├── terraform.tfvars
├── .terraform.lock.hcl
├── .gitignore
│
└── modules/
    ├── vpc/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── ec2/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

Terraform does not require these exact filenames. All top-level `.tf` files in a working directory are generally loaded together as one configuration.

---

# Providers

Providers are plugins that allow Terraform to interact with external APIs.

Example AWS provider:

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}
```

### Provider concepts

- Provider source
- Provider version
- Provider configuration
- Provider aliases
- Provider authentication
- Provider upgrades
- Provider installation
- Provider plugins

### Provider Alias

```hcl
provider "aws" {
  region = "ap-south-1"
}

provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}
```

Use an alias to configure multiple instances of the same provider.

---

# Resources

Resources represent infrastructure objects managed by Terraform.

Example:

```hcl
resource "aws_s3_bucket" "example" {
  bucket = "unique-example-bucket-name"
}
```

Resource syntax:

```hcl
resource "<PROVIDER_RESOURCE_TYPE>" "<LOCAL_NAME>" {
  argument = value
}
```

### Resource lifecycle

Terraform can:

- Create resources
- Update resources
- Replace resources
- Delete resources
- Track resources
- Detect differences
- Manage dependencies

A configuration change may cause an in-place update or resource replacement depending on the provider and resource attributes.

---

# Data Sources

Data sources retrieve information about existing infrastructure without necessarily managing its lifecycle.

Example:

```hcl
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}
```

Reference:

```hcl
data.aws_ami.amazon_linux.id
```

### Resources vs Data Sources

| Resource | Data Source |
|---|---|
| Manages infrastructure lifecycle | Reads information |
| Can create infrastructure | Does not create the queried object |
| Can update or destroy managed objects | Reads existing information |
| Uses `resource` block | Uses `data` block |

---

# Variables

Input variables parameterize Terraform configurations.

```hcl
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
```

Reference:

```hcl
instance_type = var.instance_type
```

## Variable Types

- string
- number
- bool
- list
- set
- map
- object
- tuple

### String

```hcl
variable "region" {
  type    = string
  default = "ap-south-1"
}
```

### Number

```hcl
variable "instance_count" {
  type    = number
  default = 2
}
```

### Boolean

```hcl
variable "enable_monitoring" {
  type    = bool
  default = true
}
```

### List

```hcl
variable "availability_zones" {
  type    = list(string)
  default = ["ap-south-1a", "ap-south-1b"]
}
```

### Map

```hcl
variable "tags" {
  type = map(string)

  default = {
    Environment = "dev"
    Project     = "terraform"
  }
}
```

### Object

```hcl
variable "server" {
  type = object({
    name          = string
    instance_type  = string
    monitoring     = bool
  })
}
```

### Variable Validation

```hcl
variable "environment" {
  type = string

  validation {
    condition     = contains(["dev", "qa", "prod"], var.environment)
    error_message = "Environment must be dev, qa, or prod."
  }
}
```

## Variable Precedence

Terraform variable values can come from:

- CLI `-var`
- CLI `-var-file`
- Automatically loaded `.tfvars` files
- `TF_VAR_` environment variables
- Variable defaults

Higher-precedence sources override lower-precedence sources. CLI variable arguments have higher precedence than automatically loaded variable files and environment variables.

---

# Outputs

Outputs expose values from Terraform configurations.

```hcl
output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}
```

Outputs are useful for:

- Displaying resource attributes
- Passing information between modules
- Exposing deployment results
- Integrating Terraform with automation

Sensitive outputs:

```hcl
output "database_password" {
  value     = var.database_password
  sensitive = true
}
```

Marking an output sensitive hides it in normal CLI display, but does not automatically remove it from state.

---

# Locals

Locals define reusable expressions within a configuration.

```hcl
locals {
  project_name = "cloud-platform"

  common_tags = {
    Project     = local.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
```

Reference:

```hcl
tags = local.common_tags
```

Locals help reduce duplication and simplify complex expressions.

---

# Terraform Functions

Terraform provides built-in functions for manipulating values.

Examples:

```hcl
length(var.names)
```

```hcl
upper("terraform")
```

```hcl
lower("AWS")
```

```hcl
join(",", var.names)
```

```hcl
split(",", "dev,qa,prod")
```

```hcl
lookup(var.tags, "Environment", "dev")
```

```hcl
merge(local.common_tags, var.additional_tags)
```

```hcl
file("userdata.sh")
```

```hcl
jsonencode(local.configuration)
```

```hcl
yamldecode(file("config.yaml"))
```

```hcl
coalesce(var.environment, "dev")
```

Common function categories:

- String functions
- Numeric functions
- Collection functions
- Encoding functions
- Filesystem functions
- Date and time functions
- Type conversion functions
- IP network functions

Official reference:

https://developer.hashicorp.com/terraform/language/functions

---

# Expressions and Operators

Terraform supports expressions to calculate values.

## Arithmetic

```hcl
var.instance_count + 1
```

## Comparison

```hcl
var.environment == "prod"
```

## Logical

```hcl
var.environment == "prod" && var.monitoring
```

## Conditional

```hcl
instance_type = var.environment == "prod" ? "t3.large" : "t3.micro"
```

## String Interpolation

```hcl
name = "${var.project}-${var.environment}"
```

## For Expressions

```hcl
[for name in var.names : upper(name)]
```

## Dynamic Blocks

```hcl
dynamic "ingress" {
  for_each = var.ingress_rules

  content {
    from_port   = ingress.value.from_port
    to_port     = ingress.value.to_port
    protocol    = ingress.value.protocol
    cidr_blocks = ingress.value.cidr_blocks
  }
}
```

---

# Meta-Arguments

Meta-arguments modify how Terraform manages resources and modules.

## depends_on

Explicit dependency:

```hcl
depends_on = [aws_vpc.main]
```

## count

Create multiple instances:

```hcl
resource "aws_instance" "web" {
  count         = 2
  ami           = var.ami
  instance_type = "t3.micro"
}
```

Reference:

```hcl
aws_instance.web[0].id
```

## for_each

Create resources from maps or sets:

```hcl
resource "aws_s3_bucket" "example" {
  for_each = toset(["dev", "qa", "prod"])

  bucket = "example-${each.key}"
}
```

## provider

Select a provider configuration:

```hcl
provider = aws.mumbai
```

## lifecycle

Customize resource lifecycle behavior.

## moved

Declare resource address changes.

```hcl
moved {
  from = aws_instance.old
  to   = aws_instance.new
}
```

## import

Declare infrastructure to import into Terraform management.

---

# Resource Dependencies

Terraform builds a dependency graph to determine execution order.

## Implicit Dependencies

Created automatically through references.

```hcl
resource "aws_instance" "web" {
  subnet_id = aws_subnet.public.id
}
```

Terraform knows the instance depends on the subnet.

## Explicit Dependencies

```hcl
depends_on = [aws_internet_gateway.main]
```

Use explicit dependencies only when Terraform cannot infer the required ordering from references.

Terraform may execute independent operations in parallel.

---

# Terraform State

Terraform state records the relationship between configuration and managed infrastructure.

Typical local state file:

```text
terraform.tfstate
```

State stores information such as:

- Resource addresses
- Resource IDs
- Resource attributes
- Dependency relationships
- Provider associations
- Metadata

## Why State Matters

Terraform uses state to:

- Track managed resources
- Compare configuration against tracked infrastructure
- Determine planned changes
- Map configuration resources to real-world objects
- Support resource dependencies

## State Commands

```bash
terraform state list
```

```bash
terraform state show aws_instance.web
```

```bash
terraform state mv aws_instance.old aws_instance.new
```

```bash
terraform state rm aws_instance.web
```

**Never manually edit state unless you understand the implications and have a backup.**

---

# State Management

Terraform supports local and remote state storage.

## Local State

Stored on the local machine.

Advantages:

- Simple setup
- Useful for learning
- No remote backend configuration

Disadvantages:

- Collaboration challenges
- Risk of loss
- Difficult shared locking
- State may contain sensitive data

## Remote State

State stored in a remote backend.

Benefits:

- Team collaboration
- Centralized state
- Access control
- Locking support where available
- Better operational management

---

# Remote Backends

Examples include:

- Amazon S3
- Terraform Cloud
- Azure Storage
- Google Cloud Storage

Example S3 backend:

```hcl
terraform {
  backend "s3" {
    bucket       = "company-terraform-state"
    key          = "dev/network/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}
```

Backend configuration is initialized using:

```bash
terraform init
```

Backend configuration blocks do not support ordinary Terraform input-variable interpolation.

Backend credentials should generally come from secure credential chains or environment configuration rather than hardcoded secrets.

---

# State Locking

State locking prevents concurrent operations from modifying the same state simultaneously when supported by the backend.

It helps protect against:

- Concurrent applies
- Conflicting state writes
- State corruption caused by overlapping operations

Example:

```text
Engineer A -> terraform apply
Engineer B -> terraform apply
             |
             v
       State Locking
```

Do not force-unlock state while another valid Terraform operation is running.

---

# Terraform Modules

Modules are reusable collections of Terraform configuration.

The root configuration is itself a module called the root module.

A module called by another module is a child module.

## Module Structure

```text
modules/
└── ec2/
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

## Module Example

```hcl
module "web_server" {
  source = "./modules/ec2"

  instance_type = "t3.micro"
  environment   = "dev"
}
```

### Module Benefits

- Reusability
- Standardization
- Maintainability
- Abstraction
- Reduced duplication
- Consistent infrastructure patterns

## Module Inputs and Outputs

Modules receive input variables and expose output values.

```hcl
output "instance_id" {
  value = aws_instance.web.id
}
```

Reference from root:

```hcl
module.web_server.instance_id
```

---

# Module Sources

Terraform modules can be sourced from:

- Local directories
- Git repositories
- Terraform Registry
- HTTP URLs
- Supported archive sources

Example:

```hcl
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.0.0"

  name = "example-vpc"
  cidr = "10.0.0.0/16"
}
```

Pin module versions when appropriate to maintain predictable deployments.

---

# Terraform Workspaces

Workspaces allow multiple state instances to be associated with one configuration.

Commands:

```bash
terraform workspace list
```

```bash
terraform workspace new dev
```

```bash
terraform workspace select dev
```

```bash
terraform workspace show
```

```bash
terraform workspace delete dev
```

Workspaces are useful for certain isolated state scenarios.

However, Terraform CLI workspaces are not a complete substitute for separate production environment configurations, access controls, accounts, or backend boundaries.

---

# Lifecycle Management

Terraform resource lifecycle behavior can be customized using lifecycle rules.

## create_before_destroy

```hcl
lifecycle {
  create_before_destroy = true
}
```

Attempts to create a replacement before destroying the old object when possible.

## prevent_destroy

```hcl
lifecycle {
  prevent_destroy = true
}
```

Prevents Terraform from planning destruction of the protected resource while the rule remains in configuration.

## ignore_changes

```hcl
lifecycle {
  ignore_changes = [tags]
}
```

Ignores specified attribute differences during update planning.

Use cautiously because it can conceal drift.

## replace_triggered_by

Triggers replacement based on changes to specified resources or attributes.

## precondition

Checks assumptions before resource operations.

## postcondition

Checks expected outcomes after operations.

---

# Provisioners

Provisioners execute scripts or commands during resource creation or destruction.

Types:

- `local-exec`
- `remote-exec`
- `file`

Example:

```hcl
provisioner "local-exec" {
  command = "echo Infrastructure created"
}
```

Provisioners are generally discouraged for routine configuration management because they can introduce:

- Non-idempotent behavior
- Unreliable execution
- Difficult recovery
- Hidden dependencies
- Poor reproducibility

Prefer cloud-init, image baking, configuration management, or dedicated deployment systems where appropriate.

---

# Terraform Import

Terraform can adopt existing infrastructure.

Import associates an existing object with a Terraform resource address.

Example CLI:

```bash
terraform import aws_instance.web i-0123456789abcdef0
```

Import generally requires configuration for the resource to be managed correctly afterward.

Modern Terraform also supports declarative import blocks.

```hcl
import {
  to = aws_instance.web
  id = "i-0123456789abcdef0"
}
```

After import:

```bash
terraform plan
```

Review the plan and reconcile the configuration with the actual infrastructure.

Import does not automatically generate a complete, correct configuration for every resource.

---

# Terraform Refresh and Drift

Drift occurs when infrastructure changes outside Terraform's expected configuration workflow.

Examples:

- Manual console changes
- CLI modifications
- External automation
- Resource configuration changes

Terraform can compare infrastructure observations with configuration and state.

Use:

```bash
terraform plan
```

For a refresh-only plan:

```bash
terraform plan -refresh-only
```

To apply state synchronization:

```bash
terraform apply -refresh-only
```

Refresh-only operations update state observations without intending to change remote infrastructure.

---

# Terraform Graph

Terraform constructs a dependency graph.

Generate a graph:

```bash
terraform graph
```

Render with Graphviz:

```bash
terraform graph | dot -Tpng > graph.png
```

The graph helps visualize:

- Resource dependencies
- Execution relationships
- Module relationships
- Infrastructure ordering

---

# Terraform Formatting and Validation

## Format

```bash
terraform fmt
```

## Recursive Format

```bash
terraform fmt -recursive
```

## Validate

```bash
terraform validate
```

Validation checks configuration syntax and consistency, but does not guarantee that cloud API operations will succeed.

## Plan

```bash
terraform plan
```

Plan helps identify:

- Resources to create
- Resources to update
- Resources to replace
- Resources to destroy

## Apply

```bash
terraform apply
```

Review the plan and approve changes.

---

# Terraform Security

Security principles:

- Never commit credentials
- Never hardcode access keys
- Use IAM roles and workload identity where possible
- Follow least privilege
- Protect state files
- Encrypt remote state
- Restrict state access
- Use secure secret stores
- Review plans before applying
- Use policy-as-code
- Pin provider versions
- Scan Terraform configuration
- Avoid public exposure of sensitive infrastructure
- Separate environments and privileges
- Rotate credentials
- Audit infrastructure changes

## Security Scanning Tools

- Checkov
- tfsec
- Trivy
- Terraform Cloud policy features
- OPA
- Sentinel

---

# Terraform Secrets Management

Terraform can mark values as sensitive.

```hcl
variable "database_password" {
  type      = string
  sensitive = true
}
```

However, sensitive marking does not guarantee the value is absent from state.

Recommended secret sources:

- AWS Secrets Manager
- AWS Systems Manager Parameter Store
- Azure Key Vault
- Google Secret Manager
- HashiCorp Vault

Avoid committing secret values into:

- `.tf`
- `.tfvars`
- `.tfstate`
- Git repositories
- CI/CD logs

---

# Terraform Testing

Terraform testing can include:

- Formatting checks
- Validation
- Static analysis
- Unit-style tests
- Integration tests
- Plan review
- Policy checks
- Deployment verification

Terraform native tests:

```bash
terraform test
```

Testing approaches:

- Terraform test files
- Terratest
- Checkov
- tfsec
- CI validation
- Cloud integration testing

Testing infrastructure changes before production is important.

---

# Terraform Debugging

Useful environment variables:

```bash
export TF_LOG=DEBUG
```

```bash
export TF_LOG=TRACE
```

Log to a file:

```bash
export TF_LOG_PATH=terraform.log
```

Disable logging:

```bash
unset TF_LOG
```

PowerShell:

```powershell
$env:TF_LOG="DEBUG"
```

```powershell
$env:TF_LOG_PATH="terraform.log"
```

Terraform logs can contain sensitive information. Protect log files and avoid sharing them without reviewing their contents.

---

# Terraform CI/CD

Terraform commonly integrates with:

- GitHub Actions
- Jenkins
- GitLab CI
- Azure DevOps
- CircleCI
- Terraform Cloud

## Typical Infrastructure Pipeline

```text
Developer
   |
   v
Git Branch
   |
   v
Pull Request
   |
   v
terraform fmt -check
   |
   v
terraform validate
   |
   v
Security Scanning
   |
   v
terraform plan
   |
   v
Code Review / Approval
   |
   v
Merge
   |
   v
terraform apply
   |
   v
Infrastructure Deployment
```

## CI/CD Responsibilities

### CI

- Format checks
- Validation
- Static analysis
- Tests
- Security scans
- Plan generation

### CD

- Approval
- Apply execution
- Environment promotion
- Deployment verification

Use separate credentials and approval controls for production.

---

# Terraform Environment Management

Common environments:

- Development
- Testing
- QA
- UAT
- Pre-production
- Production

Environment strategies include:

- Separate directories
- Separate root modules
- Separate state files
- Separate backend keys
- Separate cloud accounts or subscriptions
- Workspace-based isolation where appropriate

Example:

```text
environments/
├── dev/
├── qa/
├── staging/
└── prod/
```

Production environments should have stronger access controls, reviews, and change approvals.

---

# Terraform Best Practices

1. Use version control.
2. Add `.terraform/` to `.gitignore`.
3. Commit `.terraform.lock.hcl`.
4. Never commit state files.
5. Use remote state for collaborative environments.
6. Enable supported state locking.
7. Use least-privilege IAM.
8. Avoid hardcoded credentials.
9. Use variables for reusable configuration.
10. Use outputs for useful resource information.
11. Build reusable modules.
12. Pin provider and module versions.
13. Run `terraform fmt`.
14. Run `terraform validate`.
15. Review plans before applying.
16. Avoid unnecessary explicit dependencies.
17. Use `for_each` for stable keyed resource collections when appropriate.
18. Avoid excessive use of provisioners.
19. Keep production state isolated.
20. Use CI/CD for controlled deployment.
21. Protect production branches.
22. Require pull request reviews.
23. Use security scanning.
24. Document module inputs and outputs.
25. Back up state and protect access.
26. Avoid routine manual state editing.
27. Avoid force-unlocking active operations.
28. Use resource `moved` blocks for safe refactoring when possible.
29. Use import workflows for existing infrastructure.
30. Keep configuration readable and maintainable.

---

# Terraform vs Other IaC Tools

| Tool | Primary Approach | Common Use |
|---|---|---|
| Terraform | Declarative | Multi-cloud infrastructure |
| OpenTofu | Declarative | Open-source Terraform-compatible IaC |
| AWS CloudFormation | Declarative | AWS-native infrastructure |
| AWS CDK | Imperative code generating declarative templates | AWS infrastructure development |
| Pulumi | General-purpose programming languages | Infrastructure automation |
| Ansible | Procedural/task-oriented automation | Configuration management and orchestration |
| Kubernetes manifests | Declarative | Kubernetes resource management |

Terraform and Ansible can complement each other:

- Terraform provisions infrastructure.
- Ansible configures operating systems and applications.

This is a common pattern, not a strict rule.

---

# Important Terraform Files

| File | Purpose |
|---|---|
| `main.tf` | Main infrastructure resources |
| `provider.tf` | Provider configuration |
| `versions.tf` | Terraform and provider version constraints |
| `variables.tf` | Input variables |
| `outputs.tf` | Output values |
| `locals.tf` | Local expressions |
| `backend.tf` | Backend configuration |
| `terraform.tfvars` | Variable values |
| `.terraform.lock.hcl` | Provider dependency lock file |
| `terraform.tfstate` | Local state |
| `terraform.tfstate.backup` | Local state backup in certain workflows |
| `.terraform/` | Working directory cache and downloaded components |

---

# Recommended `.gitignore`

```gitignore
# Terraform working directory
**/.terraform/

# Terraform state
*.tfstate
*.tfstate.*
*.tfstate.backup

# Variable files may contain secrets
*.tfvars
*.tfvars.json

# Crash logs
crash.log
crash.*.log

# Local override files
override.tf
override.tf.json
*_override.tf
*_override.tf.json

# CLI configuration
.terraformrc
terraform.rc
```

**Do not ignore `.terraform.lock.hcl` by default.** It should generally be committed to ensure consistent provider selections.

---

# Common Errors

| Error | Possible Cause |
|---|---|
| Provider not installed | Run `terraform init` |
| Invalid configuration | Review HCL syntax and run `terraform validate` |
| Authentication failure | Check credential chain and IAM permissions |
| Resource already exists | Import it or reconcile ownership |
| State lock error | Check for active operations and stale locks |
| Dependency cycle | Review resource references and `depends_on` |
| Provider version conflict | Reconcile version constraints |
| Unexpected replacement | Review immutable attributes and lifecycle |
| Drift detected | Compare actual infrastructure and configuration |
| Access denied | Review permissions and organizational restrictions |
| Backend initialization failure | Check backend configuration and access |
| Large Git push | Ensure generated provider cache and state are not tracked |

---

# Learning Roadmap

## Beginner

- Infrastructure as Code
- Terraform installation
- HCL
- Providers
- Resources
- Variables
- Outputs
- Locals
- Data sources
- Basic CLI commands
- `init`, `plan`, `apply`, `destroy`

## Intermediate

- State management
- Remote backends
- State locking
- Modules
- Workspaces
- `count`
- `for_each`
- Dynamic blocks
- Lifecycle rules
- Import
- Dependencies
- Functions
- Expressions

## Advanced

- Multi-environment architecture
- Module design
- Remote state patterns
- CI/CD integration
- Security scanning
- Policy as Code
- Terraform testing
- Drift management
- State migration
- Resource refactoring
- Provider aliases
- Large-scale infrastructure architecture

## DevOps / Production

- GitOps workflows
- Infrastructure promotion
- Automated plan review
- Controlled production applies
- Cloud identity federation
- Secret management
- Infrastructure testing
- Compliance
- Auditability
- Disaster recovery
- State backup and recovery
- Multi-account architecture

---

# Official Documentation

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Terraform Language](https://developer.hashicorp.com/terraform/language)
- [Terraform CLI](https://developer.hashicorp.com/terraform/cli)
- [Terraform Providers](https://developer.hashicorp.com/terraform/language/providers)
- [Terraform Resources](https://developer.hashicorp.com/terraform/language/resources)
- [Terraform Modules](https://developer.hashicorp.com/terraform/language/modules)
- [Terraform State](https://developer.hashicorp.com/terraform/language/state)
- [Terraform Backends](https://developer.hashicorp.com/terraform/language/backend)
- [Terraform Functions](https://developer.hashicorp.com/terraform/language/functions)
- [Terraform Testing](https://developer.hashicorp.com/terraform/language/tests)
- [Terraform Best Practices](https://developer.hashicorp.com/terraform/tutorials)

---

## Repository Purpose

This repository contains hands-on Terraform practice covering:

- Infrastructure provisioning
- AWS provider configuration
- Resource creation
- Variables and outputs
- Terraform fundamentals
- Infrastructure automation
- IaC best practices

The goal is to build practical knowledge of Terraform and progress toward production-ready Infrastructure as Code workflows.

---

**Infrastructure as Code | Automation | Cloud Engineering | DevOps**

---

# Production State Operations

State is Terraform's mapping between configuration addresses and real infrastructure objects. In production, state operations are controlled changes—not routine file edits.

## Operational rules

1. Confirm the workspace, backend, account, region, and state key before every state-changing operation.
2. Back up state before performing a recovery or manual state operation.
3. Use a reviewed plan to understand the impact before applying.
4. Coordinate state-changing work with the team and CI pipeline.
5. Prefer supported commands and `moved` / `import` blocks over editing raw state JSON.
6. Do not assume that removing an object from state deletes the real infrastructure.

## State command quick reference

```bash
terraform state list
terraform state show 'aws_instance.web'
terraform state mv 'aws_instance.old' 'aws_instance.new'
terraform state rm 'aws_instance.web'
terraform state pull > state-backup.json
terraform state push state-recovered.json
```

`state push` is a high-risk recovery operation. Verify lineage, serial, backend, and intended state before using it. Do not push a backup blindly over a newer remote state.

## What `state rm` actually does

`terraform state rm ADDRESS` removes Terraform's tracking association. It does **not** destroy the remote resource. If configuration still declares that resource, a later plan may propose creating another object or report a naming/uniqueness conflict. Use it only when intentionally handing management away or preparing a controlled re-import.

---

# State Recovery and Disaster Recovery

## Scenario: state file is accidentally deleted

For remote S3 state, first verify the exact bucket, key, versioning, permissions, and whether the object is actually missing. If versioning is enabled, identify and restore the correct prior object using an approved recovery procedure. Coordinate to prevent concurrent applies while recovering.

For local state, check backups and the Terraform state backup file, then reconcile against actual infrastructure. Do not simply run `terraform apply` with an empty state against existing resources.

## Scenario: state exists but is corrupt or inconsistent

1. Stop automated applies and communicate a change freeze.
2. Identify the affected backend key and resource scope.
3. Preserve current remote object and lock metadata for investigation.
4. Retrieve a known-good version or backup.
5. Validate that the recovered state belongs to the intended configuration/backend.
6. Restore through a reviewed procedure.
7. Run `terraform plan` and investigate every proposed create, delete, or replacement.
8. Resume automation only after state and infrastructure mapping are trusted.

## S3 backend resilience checklist

- Enable S3 versioning on the state bucket.
- Restrict bucket and object access with least privilege.
- Encrypt state at rest and use TLS in transit.
- Enable native S3 lockfile where supported (`use_lockfile = true`).
- Consider bucket-level protections and audit logging appropriate to the organization.
- Keep state keys separated by environment/account/stack.
- Protect state contents as sensitive: state can contain secrets even when variables are marked `sensitive`.

---

# Locking, Concurrency, and Stale Locks

## Why locking exists

A lock prevents overlapping state-changing Terraform operations against the same state from racing and overwriting each other's updates. Locking does not prevent someone from manually changing cloud resources outside Terraform.

## S3 native lockfile example

```hcl
terraform {
  backend "s3" {
    bucket       = "company-terraform-state"
    key          = "prod/network/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}
```

The lock object is associated with the state key. Backend configuration and supported Terraform version must be checked against the organization's pinned Terraform release.

## Legacy DynamoDB locking

Some existing S3 backend deployments use a DynamoDB table for state locking. Understand the legacy mechanism and migration path because organizations may still operate it. For new designs, check current Terraform backend guidance; native S3 lockfiles are the preferred direction and DynamoDB-based locking is deprecated in current Terraform guidance.

## Scenario: lock acquisition fails

- Determine whether a Terraform process or pipeline is actively running.
- Identify the owner and operation from lock metadata.
- Check CI jobs, engineer sessions, and backend activity.
- Wait for a valid operation to finish or have the owner cancel safely.
- Only if the lock is confirmed stale and the operation is no longer active, use the documented unlock procedure.

```bash
terraform force-unlock LOCK_ID
```

Never force-unlock merely because a lock is inconvenient. Doing so while another operation is active can allow concurrent writes and damage state consistency.

## Concurrency controls

- One controlled apply path per state.
- CI concurrency groups or pipeline locks keyed to backend/state.
- Production apply permissions restricted to an approved identity.
- Plan and apply against the same reviewed change where the workflow supports saved plans.
- Avoid separate pipelines applying the same state simultaneously.

---

# Plan Interpretation and Replacement Decisions

Terraform plan symbols commonly mean:

| Symbol | Meaning |
|---|---|
| `+` | Create |
| `-` | Destroy |
| `~` | Update in place |
| `-/+` or `+/-` | Replacement (destroy/create or create/destroy ordering) |
| `<=` | Read during apply in relevant plan output |

Always read the complete resource diff and the provider's replacement annotations. A changed attribute can be mutable for one resource and replacement-only for another; do not memorize a universal rule.

## Scenario: only an instance type changes

If the provider supports changing the EC2 instance type in place, Terraform generally plans an in-place update (`~`). The operational impact can still include stop/start behavior or interruption depending on the API and resource context. Confirm the plan and AWS behavior.

## Scenario: resource label changes in HCL

Changing the local address, for example:

```hcl
resource "aws_instance" "web" { ... }
```

to:

```hcl
resource "aws_instance" "app" { ... }
```

without a state move declaration can make Terraform interpret the old address as removed and the new address as added—potentially a destroy/create plan. Preserve identity with a `moved` block or an appropriate `terraform state mv` operation, then verify the plan shows no unintended replacement.

## Scenario: plan shows unexpected replacement

1. Read the exact attribute marked `forces replacement` / replacement-required.
2. Check provider documentation and version.
3. Confirm whether the value is genuinely changing or was normalized/computed.
4. Check provider upgrade effects and drift.
5. Review lifecycle constraints and dependencies.
6. Do not apply until the replacement impact, data loss risk, and downtime are understood.

---

# Safe Refactoring and Resource Address Changes

## Preferred approach: `moved` block

```hcl
moved {
  from = aws_instance.web
  to   = aws_instance.app
}
```

This tells Terraform that the same managed object has a new address. Keep the block for an appropriate compatibility period when shared modules/configurations are upgraded across teams.

## `terraform state mv`

Useful for a controlled state-address change when configuration is being reorganized:

```bash
terraform state mv \
  'module.old.aws_instance.web' \
  'module.compute.aws_instance.web'
```

Coordinate the operation, back up state, ensure the destination address is correct, and inspect a plan immediately afterward.

## Moving resources into a module

Typical process:

1. Create module configuration matching the existing resource.
2. Move the resource address with a `moved` block or state operation.
3. Review plan for address-only movement.
4. Confirm no remote replacement or destruction is planned.
5. Apply through the normal reviewed workflow.

---

# Importing Existing Infrastructure

Import is used when a real resource exists but Terraform does not yet manage it, or when adopting an object into a configuration.

## Declarative import block

```hcl
import {
  to = aws_s3_bucket.existing
  id = "company-existing-bucket"
}
```

Then define the matching resource configuration, run `terraform plan`, and review the import and any subsequent proposed changes.

## CLI import

```bash
terraform import aws_s3_bucket.existing company-existing-bucket
```

Import generally establishes state mapping; it does not automatically produce a complete, correct desired configuration. After importing:

1. Inspect the imported state.
2. Write configuration matching the real object's settings.
3. Run plan.
4. Reconcile differences.
5. Avoid applying destructive changes until configuration accurately represents the resource.

## Adoption pitfalls

- Import ID formats vary by resource.
- Importing into the wrong address/backend can create confusion.
- Existing resources may contain settings omitted from initial configuration.
- Some resources have multiple associated objects or require separate imports.
- Do not import a resource already tracked in another state without an ownership and migration plan.

---

# Module Design for Teams

A good module is an interface with clear inputs, outputs, constraints, and ownership—not simply a folder containing many resources.

## Design principles

- Keep modules cohesive: one meaningful capability or infrastructure unit.
- Expose only necessary variables and outputs.
- Validate inputs and document defaults.
- Avoid excessive Boolean flags that make a module hard to reason about.
- Pin and test module/provider versions.
- Keep environment-specific values in root configurations, not hidden inside reusable modules.
- Avoid modules that abstract away every provider argument or make debugging difficult.
- Use provider aliases deliberately for cross-account or multi-region patterns.
- Define ownership boundaries so multiple states do not manage the same resource.

## Example interface

```hcl
variable "name" {
  type        = string
  description = "Name prefix for the workload"
}

variable "environment" {
  type        = string
  description = "Deployment environment"

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment must be dev, qa, staging, or prod."
  }
}

output "security_group_id" {
  description = "Security group created for the workload"
  value       = aws_security_group.this.id
}
```

## Module release practice

- Version modules using Git tags or a module registry.
- Introduce breaking changes through major-version increments where semantic versioning is used.
- Test changes before publishing.
- Review upgrade plans in consuming environments.
- Maintain migration notes for renamed inputs, outputs, and resource addresses.

---

# Production CI/CD and Identity

## Example controlled workflow

```text
Pull request
  -> fmt / validate
  -> static security checks
  -> tests
  -> terraform plan
  -> reviewer checks plan
  -> merge to protected branch
  -> production approval
  -> apply reviewed plan
  -> verify deployed resources and health
  -> publish logs / audit evidence
```

## Identity and credential strategy

Prefer short-lived workload identity federation (for example, GitHub Actions OIDC to AWS IAM role) over long-lived access keys stored in pipeline variables. For Jenkins or other runners, use an approved role-assumption pattern and credential store; do not bake credentials into images or source.

## Separation of duties

- Pull-request authors should not silently approve their own high-risk production change where policy requires independent review.
- CI plan identity should have enough access to read and plan, while apply identity is tightly controlled.
- Restrict production apply to protected branches and approved environments.
- Log who approved and executed each apply.
- Keep secrets out of plan artifacts, console output, and logs; protect plan files because they can contain sensitive values.

## Saved plan caution

A saved plan can bind a specific proposed set of changes, but it may become stale if state or configuration changes. Re-plan when Terraform reports a stale plan or the deployment context changes. Do not treat a plan file as harmless public output.

---

# Multi-Environment and Multi-Account Design

## Recommended isolation considerations

- Separate state per stack and environment.
- Consider separate AWS accounts for dev/test/prod.
- Separate backend keys and access policies.
- Use distinct deployment roles and permission boundaries.
- Keep provider aliases explicit for cross-account or multi-region operations.
- Avoid broad credentials that can mutate every account.
- Promote reviewed code through environments; do not copy/paste configuration manually.

## Example layout

```text
infra/
├── modules/
│   ├── vpc/
│   ├── app/
│   └── database/
└── live/
    ├── dev/
    │   ├── network/
    │   └── app/
    ├── staging/
    │   ├── network/
    │   └── app/
    └── prod/
        ├── network/
        └── app/
```

Choose separate directories/root modules or a repository strategy that makes environment boundaries and ownership clear. CLI workspaces can be useful but are not by themselves a security boundary or complete production account strategy.

## Remote state data access

Use `terraform_remote_state` only when appropriate and understand that access to a state object may expose sensitive outputs or state contents. Prefer explicit, narrowly scoped interfaces for cross-stack data where feasible.

---

# Drift, Partial Applies, and Failure Handling

## Drift

Drift means actual infrastructure differs from the configuration/state expectations. A refresh-aware plan can reveal external changes.

```bash
terraform plan
terraform plan -refresh-only
```

Do not reflexively apply to “fix” drift. First determine whether the manual change was:
- an emergency correction that should be codified,
- an unauthorized change to revert,
- an intentional change that should be adopted,
- or an indicator that Terraform ownership is unclear.

## Apply fails halfway

Terraform is not a single atomic transaction across all resources. Some resources may have been successfully created or changed before a later operation fails.

Response:
1. Read the error and identify completed/failed resources.
2. Check state and actual cloud resources.
3. Do not assume everything rolled back.
4. Fix the root cause.
5. Run a fresh plan.
6. Apply only after reviewing the resulting delta.

## Resource manually deleted from cloud

If Terraform still tracks it and configuration declares it, a refresh-aware plan may show it missing and propose recreation. Confirm that recreation is desired, verify dependencies and naming, then apply.

## Resource manually created outside Terraform

Terraform will not automatically manage an unrelated object just because it exists. Import it if it should become Terraform-owned; otherwise ensure naming and ownership boundaries prevent conflicts.

## Provider/API timeout

A timeout does not always mean the cloud operation failed. Check the provider error, cloud API/event history, and actual resource status before retrying. Repeated blind retries can create duplicates or conflicting operations for resources with non-idempotent workflows.

---

# Production Change Management and Rollback

Terraform's rollback is generally a new forward change—not a universal transaction rollback.

## Safe change sequence

1. Define the intended change and blast radius.
2. Review dependencies and state ownership.
3. Run formatting, validation, tests, and security checks.
4. Generate and review plan.
5. Obtain required approvals.
6. Apply through controlled identity.
7. Verify infrastructure and application health.
8. Capture logs, plan/apply output, and change record.
9. If faulty, revert configuration or create corrective code and plan it.
10. Restore data or resources from backups when Terraform cannot reverse destructive data changes.

## High-risk resource examples

- Database replacement or deletion
- S3 bucket destruction
- Security group exposure
- Route table changes affecting connectivity
- IAM policy changes affecting access
- Load balancer listener/target changes
- KMS key deletion or policy modification
- State/backend migration

For these, assess backup, retention, maintenance window, rollback feasibility, and dependent workloads before approval.

---

# Terraform AWS Production Patterns

## EC2 behind an ALB

- Provision ALB, listeners, target groups, health checks, security groups, and EC2/ASG through Terraform.
- Restrict instance ingress to the ALB security group rather than broad internet CIDRs.
- Use an Auto Scaling Group or equivalent resilient deployment pattern when appropriate.
- Make health checks and capacity requirements part of change review.
- Roll instances in controlled batches for patching or replacement.
- Terraform manages desired infrastructure; deployment/patch orchestration may be handled by separate systems.

## EKS / Kubernetes

Terraform can provision the cluster, IAM integration, networking, and supporting cloud resources. Application workloads may be managed through Helm, Kubernetes providers, or GitOps. Define clear ownership to avoid two tools managing the same object fields/resources.

## Database resources

- Protect destructive changes with appropriate lifecycle/organizational controls.
- Use managed backups, retention, encryption, and maintenance windows.
- Do not assume `prevent_destroy` is a substitute for backup or access control.
- Review replacement plans carefully because data resources may require migration and downtime.

---

# Senior-Level Scenario Playbook

Use these as verbal interview prompts. Answer with: **scope/context → diagnosis → safe action → validation → prevention**.

## Scenario 1: Two engineers run apply at the same time

Explain remote backend locking, how the second operation behaves, how CI concurrency should be controlled, and why force-unlock is not the first response.

## Scenario 2: State file is lost

Explain backend/versioning/backup recovery, freeze applies, verify exact key and lineage, restore safely, and validate with plan. Never recreate infrastructure blindly.

## Scenario 3: HCL resource label is renamed

Explain address identity, `moved` block or `state mv`, and how to ensure the plan does not destroy/recreate the remote resource.

## Scenario 4: Instance type changed

Read plan: in-place update or replacement depends on provider/resource behavior. Explain operational interruption and validate the AWS API behavior.

## Scenario 5: Apply failed after creating three resources

Terraform may have completed partial changes. Inspect state and cloud resources, fix root cause, generate a fresh plan, and continue safely.

## Scenario 6: Production resource manually changed

Run a refresh-aware plan, decide whether to codify, revert, or adopt the drift, and use reviewed change management.

## Scenario 7: Existing bucket must be brought under Terraform

Write matching resource configuration, import by correct identifier, inspect state, reconcile attributes, plan carefully, and ensure only one state owns it.

## Scenario 8: A module upgrade proposes replacements

Check module/provider release notes, diff inputs and addresses, use migration/moved blocks if appropriate, test in nonproduction, and review each replacement before rollout.

## Scenario 9: CI plan succeeds but apply fails with AccessDenied

Check the identity used at apply time, assumed role, trust policy, session permissions, resource policies, KMS/bucket permissions, SCP/permission boundaries, and region/account. Avoid adding broad AdministratorAccess as a shortcut.

## Scenario 10: Terraform wants to recreate a manually deleted EC2

Confirm intended desired state and whether deletion was planned. If recreation is appropriate, review the new plan and dependencies; if deletion was intentional, update configuration/ownership.

## Scenario 11: Need to split one state into two

Define ownership and dependency boundaries, freeze changes, back up state, move selected addresses using supported state operations, update configurations/backend keys, validate each resulting plan, and avoid duplicate ownership.

## Scenario 12: Plan unexpectedly destroys a database

Stop. Identify the exact diff and cause, verify address/backend/environment, check replacement-required attributes, protect data and backups, and do not apply until a safe migration/retention plan exists.

## Scenario 13: A stale lock is reported

Find active operations and lock owner first. Only unlock after independently confirming the lock is stale and no process can still write.

## Scenario 14: Terraform state contains a password

Treat state and plan output as sensitive. Restrict backend access, encrypt, rotate exposed credentials if necessary, remove secrets from future configuration paths, and remember that `sensitive = true` redacts display but does not necessarily remove values from state.

## Scenario 15: Deploy to 50 AWS accounts

Use account-specific roles and short-lived identity, controlled account/region mapping, separate state boundaries, reusable modules, concurrency limits, staged rollout/canaries, centralized logs, and clear rollback/stop criteria.

---

# Hands-On Lab Checklist

Complete these labs in a disposable AWS account before claiming production confidence.

- [ ] Create S3 remote state with versioning and native lockfile.
- [ ] Confirm two simultaneous operations against the same state are serialized.
- [ ] Change a mutable EC2 attribute and interpret the in-place plan.
- [ ] Change a replacement-required attribute and explain the replacement.
- [ ] Rename a resource using a `moved` block and verify no recreation.
- [ ] Import an existing resource and reconcile configuration.
- [ ] Remove a resource from state in a lab and explain why the cloud object remains.
- [ ] Simulate a failed apply and inspect partial infrastructure/state.
- [ ] Detect a manual drift change and decide whether to codify or revert.
- [ ] Create a reusable module with validated inputs and useful outputs.
- [ ] Build a PR pipeline with fmt, validate, scan, plan, approval, and apply.
- [ ] Configure short-lived CI identity rather than permanent access keys.
- [ ] Separate dev and prod state/account access.
- [ ] Recover a prior S3 state object version in a controlled lab.
- [ ] Practice a state split or resource move between modules.

---

# 4+ Years Interview Readiness Checklist

A candidate should be able to explain and demonstrate—not merely define—the following:

## Core operation

- [ ] Explain init, plan, apply, refresh behavior, and provider lock file.
- [ ] Read plan symbols and explain update vs replacement.
- [ ] Explain dependency graph, implicit dependencies, and judicious `depends_on`.
- [ ] Choose `count` vs `for_each` and discuss address stability.

## State and recovery

- [ ] Explain local vs remote state and state sensitivity.
- [ ] Describe S3 backend versioning, access control, and native locking.
- [ ] Explain legacy DynamoDB locking and current migration direction.
- [ ] Diagnose concurrent apply and stale lock.
- [ ] Recover state without blindly recreating infrastructure.
- [ ] Explain `state mv`, `state rm`, import, and moved blocks accurately.

## Engineering design

- [ ] Design reusable modules with contracts and versioning.
- [ ] Separate environments/accounts and state ownership.
- [ ] Explain provider aliases and cross-account role assumptions.
- [ ] Avoid multiple Terraform states owning the same resource.

## Delivery and security

- [ ] Build a safe PR-to-production pipeline.
- [ ] Explain OIDC/short-lived credentials and least privilege.
- [ ] Protect plan files, state, logs, and secrets.
- [ ] Integrate validation, tests, policy/security scanning, and approvals.

## Troubleshooting and judgment

- [ ] Handle drift, partial apply, API timeout, and AccessDenied.
- [ ] Stop an unsafe plan before apply and communicate blast radius.
- [ ] Explain forward-fix/rollback limitations for data resources.
- [ ] Know when Terraform is not the right tool for configuration or application deployment.

**Readiness standard:** You should be able to answer the scenarios in this guide with a coherent, safe operational sequence and support your explanation with hands-on evidence. A broad topic list alone does not establish 4+ years of production experience.

---

# Additional Official References

- [S3 backend — Terraform documentation](https://developer.hashicorp.com/terraform/language/backend/s3)
- [Terraform state](https://developer.hashicorp.com/terraform/language/state)
- [Terraform state commands](https://developer.hashicorp.com/terraform/cli/commands/state)
- [Terraform import](https://developer.hashicorp.com/terraform/cli/import)
- [Terraform moved blocks](https://developer.hashicorp.com/terraform/language/moved)
- [Terraform lifecycle meta-argument](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
- [Terraform plan](https://developer.hashicorp.com/terraform/cli/commands/plan)
- [Terraform apply](https://developer.hashicorp.com/terraform/cli/commands/apply)
