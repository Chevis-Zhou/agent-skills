#!/bin/bash
# wiki-health.sh — Post-ingest verification + wiki health check
# Pass the wiki root as $1; default assumes <wiki>/.claude/skills/wiki-ingest/ or <wiki>/.agents/skills/wiki-ingest/

set -uo pipefail
# Note: not using -e because grep returns 1 on no-match, which is normal for health checks

WIKI_DIR="${1:-$(cd "$(dirname "$0")/../../.." && pwd)}"
cd "$WIKI_DIR" || { echo "wiki-health: cannot open wiki root: $WIKI_DIR" >&2; exit 1; }
if [ ! -d concepts ]; then
  echo "wiki-health: no concepts/ under $WIKI_DIR; pass the wiki root as the first argument" >&2
  exit 1
fi

echo "=== Wiki Health Check ($(date +%Y-%m-%d)) ==="
echo ""

# 1. Page counts per domain
echo "## Concept Pages by Domain"
for domain in concepts/*/; do
  [ -d "$domain" ] || continue
  domain_name=$(basename "$domain")
  count=$(find "$domain" -name "*.md" -type f | wc -l | tr -d ' ')
  printf "  %-22s %s\n" "$domain_name" "$count"
done
total=$(find concepts/ -name "*.md" -type f | wc -l | tr -d ' ')
echo "  ----------------------"
printf "  %-22s %s\n" "TOTAL" "$total"
echo ""

# 2. Schema counts
echo "## Schema Files by Domain"
for domain in schema/*/; do
  [ -d "$domain" ] || continue
  domain_name=$(basename "$domain")
  count=$(find "$domain" -name "*.md" -type f | wc -l | tr -d ' ')
  [ "$count" -gt 0 ] && printf "  %-22s %s\n" "$domain_name" "$count"
done
echo ""

# 3. Pending inbox items
echo "## Pending Inbox Items"
inbox_count=0
for inbox_dir in raw/*/inbox; do
  [ -d "$inbox_dir" ] || continue
  domain_name=$(basename "$(dirname "$inbox_dir")")
  pending=$(grep -rl "status: inbox" "$inbox_dir" 2>/dev/null | wc -l | tr -d ' ' || true)
  if [ "$pending" -gt 0 ]; then
    echo "  $domain_name: $pending pending"
    grep -rl "status: inbox" "$inbox_dir" 2>/dev/null | while read -r f; do
      echo "    - $(basename "$f")"
    done || true
    inbox_count=$((inbox_count + pending))
  fi
done
if [ "$inbox_count" -eq 0 ]; then
  echo "  (none)"
fi
echo ""

# 4. Frontmatter completeness
echo "## Frontmatter Check"
missing_conf=0
missing_stat=0
for f in concepts/*/*.md; do
  [ -f "$f" ] || continue
  if ! head -20 "$f" | grep -q "^confidence:"; then
    echo "  MISSING confidence: $f"
    missing_conf=$((missing_conf + 1))
  fi
  if ! head -20 "$f" | grep -q "^status:"; then
    echo "  MISSING status: $f"
    missing_stat=$((missing_stat + 1))
  fi
done
total_missing=$((missing_conf + missing_stat))
if [ "$total_missing" -eq 0 ]; then
  echo "  All pages have confidence + status fields"
else
  echo "  $missing_conf missing confidence, $missing_stat missing status"
fi
echo ""

# 5. Bidirectional link spot-check (same-domain related: fields)
echo "## Bidirectional Link Check"
broken_links_file=$(mktemp)
echo 0 > "$broken_links_file"
find concepts/ -name "*.md" -type f | while IFS= read -r f; do
  slug=$(basename "$f" .md)
  domain=$(basename "$(dirname "$f")")
  in_related=false
  while IFS= read -r line; do
    case "$line" in
      related:*) in_related=true; continue ;;
    esac
    if $in_related; then
      case "$line" in
        "  - "*)
          ref="${line#  - }"
          # skip cross-domain refs (contain /)
          case "$ref" in */*) continue ;; esac
          target="concepts/$domain/$ref.md"
          if [ -f "$target" ]; then
            if ! grep -q "$slug" "$target" 2>/dev/null; then
              echo "  ONE-WAY: $slug -> $ref ($domain)"
              echo 1 > "$broken_links_file"
            fi
          fi
          ;;
        *) in_related=false ;;
      esac
    fi
  done < "$f"
done
broken=$(cat "$broken_links_file")
rm -f "$broken_links_file"
if [ "$broken" -eq 0 ]; then
  echo "  No one-way links detected"
fi
echo ""

# 6. Under-length pages (Chinese: byte-based, 500 bytes floor for frontmatter + content)
echo "## Under-Length Pages (<500 bytes)"
under=0
for f in concepts/*/*.md; do
  [ -f "$f" ] || continue
  bytes=$(wc -c < "$f" | tr -d ' ')
  if [ "$bytes" -lt 500 ]; then
    echo "  SHORT: $(basename "$(dirname "$f")")/$(basename "$f") ($bytes bytes)"
    under=$((under + 1))
  fi
done
if [ "$under" -eq 0 ]; then
  echo "  All pages meet minimum length"
fi
echo ""

# 7. New unindexed source files
echo "## Unindexed Source Files"
unindexed=0
for domain_dir in raw/*/sources; do
  [ -d "$domain_dir" ] || continue
  domain_name=$(basename "$(dirname "$domain_dir")")
  index_file="raw/$domain_name/index.md"
  [ -f "$index_file" ] || continue
  for src in "$domain_dir"/*; do
    [ -f "$src" ] || continue
    src_basename=$(basename "$src")
    if ! grep -qF "$src_basename" "$index_file" 2>/dev/null; then
      echo "  NEW: $domain_name/$src_basename"
      unindexed=$((unindexed + 1))
    fi
  done
done
if [ "$unindexed" -eq 0 ]; then
  echo "  All source files are indexed"
fi
echo ""

# 8. Recent changelog
echo "## Recent Changelog (last 5 entries)"
grep "^## " logs/changelog.md 2>/dev/null | head -5 || echo "  (no changelog found)"
echo ""

echo "=== Done ==="
