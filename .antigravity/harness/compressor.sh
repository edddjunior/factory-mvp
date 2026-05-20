#!/bin/bash

# .antigravity/skills/context-compressor.sh
# Context Compression v1.2
# Compresses the current development state into a compact shard to save tokens.

OUTPUT_FILE=".antigravity/specs/current_state.json"
TEMP_DIR=".antigravity/scratch/compressor"

mkdir -p "$TEMP_DIR"

echo "🗜️ Compressing context..."

# 1. Get current tasks (only uncompleted ones to save space)
grep -E "^- \[[ /]\]" tasks.md | head -n 20 > "$TEMP_DIR/tasks.txt"

# 2. Get git status summary
git status --short > "$TEMP_DIR/status.txt"

# 3. Get recent diff summary (stats only if too large)
DIFF_STAT=$(git diff --stat)
if [ ${#DIFF_STAT} -gt 1000 ]; then
    echo "Large diff detected. Using stat only." > "$TEMP_DIR/diff.txt"
    git diff --stat >> "$TEMP_DIR/diff.txt"
else
    git diff --unified=0 | grep -E "^[+-]" | grep -vE "^(---|\+\+\+)" | head -n 50 > "$TEMP_DIR/diff.txt"
fi

# 4. Construct JSON using file inputs to avoid "Argument list too long"
jq -n \
  --rawfile tasks "$TEMP_DIR/tasks.txt" \
  --rawfile status "$TEMP_DIR/status.txt" \
  --rawfile diff "$TEMP_DIR/diff.txt" \
  --arg date "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  '{
    timestamp: $date,
    active_tasks: $tasks,
    git_status: $status,
    recent_changes: $diff,
    compression_ratio: "Ultra"
  }' > $OUTPUT_FILE

echo "✅ Context compressed to $OUTPUT_FILE"
