#!/bin/bash
set -e

INPUT=$(cat)
TRANSCRIPT_PATH=$(echo "$INPUT" | jq -r '.transcript_path')
SESSION_ID=$(echo "$INPUT" | jq -r '.session_id')

TRANSCRIPTS_DIR="$CLAUDE_PROJECT_DIR/.design/transcripts"
mkdir -p "$TRANSCRIPTS_DIR"

TIMESTAMP=$(date +%Y%m%d-%H%M%S)
cp "$TRANSCRIPT_PATH" "$TRANSCRIPTS_DIR/${TIMESTAMP}-${SESSION_ID}.jsonl"

exit 0
