#!/bin/bash
set -e

echo "🔧 Configurando $REPO"

# Branch padrão
gh api repos/$REPO -X PATCH -f default_branch=main

# Proteção da branch main
gh api repos/$REPO/branches/main/protection \
  -X PUT \
  -f required_status_checks.strict=true \
  -f enforce_admins=true \
  -f required_pull_request_reviews.required_approving_review_count=1 \
  -f restrictions=null

# Topics padrão
gh api repos/$REPO/topics \
  -X PUT \
  -H "Accept: application/vnd.github+json" \
  -f names='["org-standard","ci","security","automation"]'

echo "✅ Repo configurado com sucesso"
