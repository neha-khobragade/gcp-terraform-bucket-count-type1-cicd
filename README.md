# GCP Terraform: Multiple Buckets with `count` (CI/CD)

Creates three Cloud Storage buckets on Google Cloud using Terraform's `count`
meta-argument, deployed by a GitHub Actions pipeline.
Authentication is keyless: the pipeline uses Workload Identity Federation (OIDC),
so no service account keys are stored anywhere.

## What it does

- Creates 3 buckets from a single resource block using `count = 3`
- Names them `neha-bucket-1-12345`, `neha-bucket-2-12345`, `neha-bucket-3-12345`
- Stores Terraform state remotely in a versioned GCS bucket
- Runs plan on pull requests and apply after merge to `main`

## Tech stack

| Tool | Purpose |
|---|---|
| Terraform | Infrastructure as code |
| Google Cloud Storage | Buckets and remote state |
| GitHub Actions | CI/CD pipeline |
| Workload Identity Federation | Keyless authentication |