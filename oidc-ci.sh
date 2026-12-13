#!/usr/bin/env bash
T=$(curl -s -H "Authorization: Bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=p2-probe" | jq -r .value)
echo "OIDC_CLAIMS $(echo "$T" | cut -d. -f2 | tr '_-' '/+' | base64 -d 2>/dev/null | jq -c '{sub,ref,event_name,actor,job_workflow_ref,workflow_ref,sha,repository,aud}')"
echo "SRC=main-script"
