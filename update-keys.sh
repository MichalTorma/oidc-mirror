#!/bin/bash
# update-keys.sh - Extract OIDC metadata for Google Workload Identity Federation

set -e

# Target base URL (your public GitHub raw URL)
# Example: https://raw.githubusercontent.com/michato/oidc-mirror/main
ISSUER_URL="${1}"

if [ -z "$ISSUER_URL" ]; then
    echo "Usage: $0 <ISSUER_URL>"
    echo "Example: $0 https://raw.githubusercontent.com/michato/oidc-mirror/main"
    exit 1
fi

echo "--- 🔍 Extracting OIDC Metadata ---"
mkdir -p .well-known openid/v1

# Fetch from local cluster
kubectl get --raw /.well-known/openid-configuration > .well-known/openid-configuration
kubectl get --raw /openid/v1/jwks > openid/v1/jwks

# Also fetch the cluster's Root CA (useful for other services)
echo "--- 🔐 Fetching Cluster Root CA ---"
kubectl get configmap kube-root-ca.crt -o jsonpath='{.data.ca\.crt}' > gimli-ca.crt

# Update the issuer URL in the configuration file to match the public URL
# This is required because GCP checks if the 'iss' in the token matches the discovery URL
sed -i "s|https://kubernetes.default.svc.cluster.local|$ISSUER_URL|g" .well-known/openid-configuration

echo "--- ✅ Extraction Complete ---"
echo "Next steps:"
echo "1. git add ."
echo "2. git commit -m \"Update OIDC keys\""
echo "3. git push"
