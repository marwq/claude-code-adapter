#!/bin/bash
set -e

if [ -n "$CLAUDE_CONFIG_DIR" ]; then
    CREDENTIALS_FILE="$CLAUDE_CONFIG_DIR/.credentials.json"
else
    CREDENTIALS_FILE="$HOME/.claude/.credentials.json"
fi

[ -f "$CREDENTIALS_FILE" ] || { echo "Error: Credentials file not found at $CREDENTIALS_FILE" >&2; exit 1; }

if [ "$1" = "--save" ] || [ "$1" = "-s" ]; then
    output_file="${2:-claude_tokens.json}"
    python3 -c "import json; print(json.dumps(json.load(open('$CREDENTIALS_FILE'))['claudeAiOauth'], indent=4))" > "$output_file"
    echo "Saved to: $output_file"
else
    python3 -c "import json; print(json.dumps(json.load(open('$CREDENTIALS_FILE'))['claudeAiOauth'], indent=4))"
fi
