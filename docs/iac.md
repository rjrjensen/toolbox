# Infrastructure as Code

## Terraform

Terraform is the IaC tool of choice — it works across multiple cloud providers
and supports multiple languages via CDKTF.

Installed via Brewfile on macOS (`hashicorp/tap/terraform`), or via Chocolatey
on Windows (`choco install terraform`).

### Basic workflow

```sh
terraform init       # Initialize working directory
terraform plan       # Preview changes
terraform apply      # Apply changes
terraform destroy    # Tear down resources
```

### Useful flags

```sh
terraform plan -out=tfplan          # Save plan to file
terraform apply tfplan              # Apply a saved plan
terraform state list                # List managed resources
terraform state show <resource>     # Inspect a resource
```

---

## CDKTF (Cloud Development Kit for Terraform)

CDKTF lets you write Terraform configurations in a real programming language
(C#, TypeScript, Python, etc.) instead of HCL.

Installed via `macos/dev.sh` using npm:

```sh
npm install --global cdktf-cli@latest
```

### Basic workflow

```sh
cdktf init --template=csharp        # Scaffold a new C# project
cdktf synth                         # Generate Terraform JSON from your code
cdktf deploy                        # Synth + apply
cdktf destroy                       # Tear down
```

### Docs

- [Terraform docs](https://developer.hashicorp.com/terraform/docs)
- [CDKTF docs](https://developer.hashicorp.com/terraform/cdktf)
