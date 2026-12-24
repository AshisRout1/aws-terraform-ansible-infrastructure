# AWS Infrastructure Provisioning with Terraform and Ansible

Reusable Terraform modules to provision an AWS VPC, public and private subnets, route tables, security groups, and EC2 instances. Ansible then configures an explicitly selected EC2 host. The example uses least-privilege security group rules and AWS credentials from the normal AWS provider/CLI credential chain.

## Architecture

```text
VPC
├── Public subnet ── Internet gateway ── public route table
│   └── EC2 (optional public IP; SSH ingress disabled by default)
└── Private subnet ── private route table (no internet egress by default)
```

The example provisions one public subnet and one private subnet across a single availability zone. The private subnet intentionally has no NAT gateway, to keep the example small and avoid hourly NAT charges. Add a NAT gateway or VPC endpoints if private instances need outbound access.

## Prerequisites

- Terraform 1.6 or later
- AWS CLI configured with a named profile or another supported credential source
- Ansible Core 2.15 or later
- An AWS account and a region with a current Amazon Linux 2023 AMI

Do not put access keys in `.tf` files, Terraform variables, Ansible inventory, or Git. Use AWS IAM Identity Center, an assumed role, or another short-lived credential method supported by your organization.

## Provision infrastructure

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Edit the values, especially the region and allowed_ssh_cidr.
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

The default SSH rule is disabled. If SSH is required, set `enable_ssh = true` and set `allowed_ssh_cidr` to a single trusted public IPv4 CIDR (for example, `203.0.113.10/32`). Never use `0.0.0.0/0` for SSH. Prefer AWS Systems Manager Session Manager for administration and keep `enable_ssh = false`.

Review the plan before applying. Terraform state contains infrastructure metadata and may contain sensitive values; keep it in a protected remote backend for shared environments, enable encryption and locking, and restrict state access. This starter uses local state unless you configure a backend.

## Configure a host with Ansible

After Terraform completes, copy the displayed instance ID and public IP to the example inventory:

```bash
cp ansible/inventory/example.yml ansible/inventory/hosts.yml
# Update the instance ID and IP, then install the AWS collection:
ansible-galaxy collection install amazon.aws
ansible-playbook -i ansible/inventory/hosts.yml ansible/playbooks/configure.yml
```

The sample playbook gathers facts and installs/starts nginx on the selected Amazon Linux host. It assumes the host can reach package repositories. Ansible does not create, destroy, or change AWS resources.

For an Ansible control host without direct SSH ingress, use AWS Systems Manager Session Manager and the appropriate Ansible connection plugin. The example inventory uses SSH only when you explicitly enable the security group rule and supply an SSH key.

## IAM guidance

Use separate identities for provisioning and configuration:

- Terraform identity: allow only the required EC2/VPC resource actions in the target account and region. Scope `iam:PassRole` to a specific instance profile role if one is added. This starter does not create IAM users, roles, or access keys.
- Ansible identity: use Session Manager/SSM permissions if using the SSM connection. Avoid giving the host broad control-plane permissions.
- Human operators: use short-lived role sessions and review Terraform plans before apply.

Exact IAM actions depend on provider features and account policy. Generate and validate an account-specific policy before using this in production.

## Variables

See `terraform/variables.tf` and `terraform/terraform.tfvars.example`. Names, CIDRs, instance type, key pair, and SSH exposure are configurable. The EC2 module uses an explicit AMI ID; provide a current Amazon Linux 2023 AMI ID for your chosen region.

## Cleanup

Remove only the resources from this example after confirming the workspace and plan:

```bash
cd terraform
terraform plan -destroy
terraform destroy
```

## Safety notes

- No AWS credentials or private keys are included.
- SSH ingress is off unless explicitly enabled and CIDR-scoped.
- The private subnet has no NAT gateway in this starter.
- Terraform apply/destroy are explicit operator commands; Ansible only configures the chosen host.
- Review costs and security settings for your account before applying.

