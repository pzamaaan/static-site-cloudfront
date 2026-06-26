# Static Site on S3 + CloudFront

A portfolio website deployed to AWS S3 with CloudFront CDN distribution using Terraform Infrastructure as Code.

## Architecture

- S3 bucket for static site hosting
- CloudFront distribution for global content delivery
- Terraform for infrastructure automation
- Bash deploy script for automated updates

## Live Site

https://d3rmkcuy8rd84b.cloudfront.net

## Project Structure
.
├── src/                    # HTML and CSS files

│   ├── index.html

│   └── style.css

├── terraform/              # Terraform IaC

│   └── main.tf

├── scripts/                # Deployment scripts

│   └── deploy.sh

└── README.md

## Prerequisites

- AWS account with credentials configured
- Terraform installed
- AWS CLI installed

## Setup

1. Configure AWS credentials:
```bash
aws configure
```

2. Initialize Terraform:
```bash
cd terraform
terraform init
```

3. Plan and apply:
```bash
terraform plan
terraform apply
```

## Deployment

To update the site after making changes to HTML/CSS:

```bash
./scripts/deploy.sh
```

This will:
- Upload files to S3
- Invalidate CloudFront cache for instant updates

## Cost

- S3: Free tier (5GB)
- CloudFront: ~$0.50-1/month for low traffic
- Total: Minimal cost for a static portfolio site
