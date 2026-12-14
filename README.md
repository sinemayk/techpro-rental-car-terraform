# Techpro Rental Car Terraform

Terraform configuration for deploying a rental car application on AWS.

The configuration uses the default VPC, creates an Application Load Balancer, an EC2 Auto Scaling Group, a MySQL RDS instance, security groups, and a Route 53 DNS record. It also updates a GitHub repository file with the RDS endpoint.

## Architecture

- **AWS region:** `us-east-1`
- **Network:** Existing default VPC and its subnets
- **Load balancing:** Internet-facing Application Load Balancer
- **Compute:** EC2 Auto Scaling Group with a launch template
- **Database:** MySQL 8.4 RDS instance in a DB subnet group
- **DNS:** Route 53 alias record pointing to the Application Load Balancer
- **Application deployment:** EC2 user data clones the application repository and configures Nginx, Gunicorn, and systemd
- **GitHub integration:** Writes `DB_HOST` to a `dbendpoint` file in the application repository

The EC2 instances run Ubuntu 24.04 and use the `t3.micro` instance type by default. The Auto Scaling Group maintains 1-3 instances and starts with two instances.

## Repository Structure

```text
.
|-- data.tf
|-- main.tf
|-- output.tf
|-- provider.tf
|-- variable.tf
|-- terraform.tfvars
|-- modules/
|   |-- alb/
|   |-- compute/
|   |-- network/
|   `-- rds/
`-- README.md
```

`terraform.tfvars` is intentionally ignored by Git because it contains sensitive deployment values.

## Prerequisites

- Terraform 1.x
- An AWS account with credentials configured locally
- Permission to create EC2, Auto Scaling, ALB, RDS, Route 53, and security group resources
- An existing default VPC with available subnets
- An existing EC2 key pair
- An existing Route 53 hosted zone
- An existing GitHub repository containing the application
- A GitHub personal access token stored in AWS Systems Manager Parameter Store

The GitHub token must be stored as an SSM parameter named `git-token`. The Terraform AWS provider reads it with `data.aws_ssm_parameter.rental`.

The GitHub token requires permission to read and update the application repository. The application repository must contain the files and commands expected by `modules/compute/userdata.sh`, including `requirements.txt`, `gunicorn.service.template`, and `nginx.template`.

## Configuration

Create `terraform.tfvars` in the project root:

```hcl
repo-name   = "techpro-rental-car"
git-user    = "your-github-username"
app-name    = "rentalcar"
key-name    = "your-ec2-key-pair"
domain-name = "rentalcar.example.com"
hosted-zone = "example.com"
dbname      = "rentalcar"
dbuser      = "admin"
dbsifre     = "change-me"
secret-key  = "change-me"
```

Replace all example values. `dbsifre` and `secret-key` are marked sensitive in Terraform.

## Variables

| Variable | Description |
|---|---|
| `repo-name` | GitHub application repository name |
| `git-user` | GitHub account that owns the repository |
| `app-name` | Application and systemd/Nginx service name |
| `key-name` | Existing AWS EC2 key pair name |
| `domain-name` | Full application domain name |
| `hosted-zone` | Existing Route 53 hosted zone name |
| `dbname` | RDS database name |
| `dbuser` | RDS master username |
| `dbsifre` | RDS master password (sensitive) |
| `secret-key` | Flask application secret key (sensitive) |

## Deployment

From the project root:

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Review the plan carefully before confirming the apply command.

To display the generated URLs:

```powershell
terraform output
```

The configuration provides:

- `dns-name`: HTTP URL using the Application Load Balancer DNS name
- `websiteurl`: HTTP URL using the Route 53 record

## Destroy

Remove all resources managed by this configuration:

```powershell
terraform destroy
```

Review the destroy plan before confirming.

## Security Notes

- Keep `terraform.tfvars`, Terraform state files, and credentials out of version control.
- The repository `.gitignore` excludes `*.tfvars`, `*.tfstate`, and `.terraform/`.
- The EC2 security group currently allows SSH from `0.0.0.0/0`. Restrict SSH access to a trusted IP or CIDR before production use.
- The RDS instance is not publicly accessible.
- Use a strong database password and Flask secret key.
- Rotate the GitHub token periodically and use the minimum required permissions.
- The load balancer currently uses HTTP only. Add an HTTPS listener and certificate for production.
- Use a remote Terraform backend with encryption and state locking for team environments.

## Provider Versions

- AWS provider: `5.92.0`
- GitHub provider: `6.6.0`

The provider versions are locked in `.terraform.lock.hcl`.
