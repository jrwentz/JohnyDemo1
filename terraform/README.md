# Terraform Learning Example

This directory contains Terraform configurations for deploying the Docker container to Google Cloud.

## Files

- `main.tf` - Main Terraform configuration with variables and provider setup
- `cloud-run-example.tf` - Complete example deploying to Google Cloud Run

## Prerequisites

1. Install Terraform: <https://developer.hashicorp.com/terraform/downloads>

2. Install Google Cloud SDK: <https://cloud.google.com/sdk/docs/install>

3. Authenticate with Google Cloud:

   ```bash
   gcloud auth login
   gcloud auth application-default login
   ```

4. Set the default Google Cloud Project:

   ```bash
   gcloud config set project johny-demo-project
   ```

## Usage

### Initialize Terraform

```bash
cd terraform
terraform init
```

### Set Your Project ID

Create a `terraform.tfvars` file:

```hcl
gcp_project_id = "johny-demo-project"
gcp_region     = "us-central1"
```

Or set it via environment variable:

```bash
export TF_VAR_gcp_project_id="your-project-id"
```

### Review the Execution Plan

```bash
terraform plan
```

### Apply the Configuration

```bash
terraform apply
```

After successful deployment, Terraform will output the URL where your app is running!

### Destroy Resources (when done)

```bash
terraform destroy
```

## Customization

You can customize the deployment by editing your `terraform.tfvars` file:

```hcl
gcp_project_id  = "my-project-id"
gcp_region      = "us-west1"
app_name        = "my-custom-app"
container_image = "ghcr.io/your-username/your-repo:latest"
```

## What This Creates

The Cloud Run example creates:

- Cloud Run service (serverless container platform)
- IAM policy for public access
- Automatic HTTPS endpoints
- Auto-scaling from 0 to 10 instances

## Cost Information

✅ **Good news!** Google Cloud Run has a generous free tier:

- 2 million requests per month
- 360,000 GB-seconds of memory
- 180,000 vCPU-seconds of compute time

For this simple static website, you'll likely stay within the free tier. When idle (no traffic), Cloud Run scales to zero, so you pay nothing.

[View Cloud Run Pricing](https://cloud.google.com/run/pricing)

## Learning Resources

- [Terraform Google Provider Docs](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Google Cloud Run Documentation](https://cloud.google.com/run/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)

## Troubleshooting

### "API not enabled" error

If you see an error about APIs not being enabled, wait a minute and run `terraform apply` again. The API enablement can take a moment to propagate.

### Authentication issues

Make sure you've run both authentication commands:

```bash
gcloud auth login
gcloud auth application-default login
```

### Project not found

Verify your project ID is correct:

```bash
gcloud projects list
```
