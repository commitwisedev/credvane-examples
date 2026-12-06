#!/usr/bin/env bash
# An example of a script that reads its credentials through credvane run, so it never sees a token for Credvane and
# never writes a value anywhere:
#
#   credvane run github-read=GH_TOKEN deploy-key -- ./deploy.sh staging
#
# credvane run sets GH_TOKEN and DEPLOY_KEY, then replaces itself with this script, so signals and the exit code pass
# straight through.
set -euo pipefail

: "${GH_TOKEN:?run this through credvane run (GH_TOKEN is not set)}"
: "${DEPLOY_KEY:?run this through credvane run (DEPLOY_KEY is not set)}"

environment=${1:-staging}
echo "Deploying to $environment as $(gh api user --jq .login)"
curl -fsS -H "Authorization: Bearer $DEPLOY_KEY" "https://deploy.example.com/api/deploy?env=$environment"
