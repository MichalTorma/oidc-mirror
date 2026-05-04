# OIDC Mirror for Google Workload Identity Federation

This repository hosts the public OIDC discovery documents for the local Kubernetes cluster.
It is mirrored to GitHub to allow Google Cloud to verify cluster identities without direct access to the internal API server.

## Structure
- `.well-known/openid-configuration`: The OIDC discovery document.
- `openid/v1/jwks`: The JSON Web Key Set (public keys).
- `gimli-ca.crt`: The internal cluster Root CA certificate.

## How to update
1. Run `./update-keys.sh` (requires kubectl access).
2. Git commit and push to Forgejo.
3. Forgejo will mirror to GitHub.
4. Google Cloud will fetch the keys from GitHub.
