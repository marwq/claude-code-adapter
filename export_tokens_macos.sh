#!/bin/bash
set -e

SERVICE="Claude Code-credentials"
ACCOUNT=$(whoami)

credentials=$(security find-generic-password -s "$SERVICE" -w 2>/dev/null || { echo "Error: Tokens not found in Keychain" >&2; exit 1; })

if [ "$1" = "--save" ] || [ "$1" = "-s" ]; then
    output_file="${2:-claude_tokens.json}"
    echo "$credentials" | python3 -c 'import sys,json; print(json.dumps(json.load(sys.stdin)["claudeAiOauth"], indent=4))' > "$output_file"
    echo "Saved to: $output_file"
else
    echo "$credentials" | python3 -c 'import sys,json; print(json.dumps(json.load(sys.stdin)["claudeAiOauth"], indent=4))'
fi
