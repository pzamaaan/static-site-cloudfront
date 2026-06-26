#!/bin/bash

set -e

S3_BUCKET="aman-pz-portfolio-773802564396"
CLOUDFRONT_ID="E2I5FKVYE5PTDT"

echo "Deploying site to S3..."

aws s3 sync "$(dirname "$0")/../src/" s3://$S3_BUCKET/ --delete

echo "Files uploaded to S3"

echo "Invalidating CloudFront cache..."
aws cloudfront create-invalidation --distribution-id $CLOUDFRONT_ID --paths "/*"

echo "Cache invalidated"
echo "Site deployed successfully"
