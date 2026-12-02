#!/bin/bash
# Portability check: installs every skill into a throwaway project with a fresh HOME,
# exactly as the README describes (.claude/skills/ and .agents/skills/), then checks
# for host-only paths, missing files, undocumented placeholders and wiki-health.sh behaviour.
# Usage: docs/portability-audit/check.sh [repo-root]   (exit 0 = no flags)
set -u
# PRIVATE_TERMS: optional extra regex alternatives (e.g. your own names or coined terms) to flag.
REPO=${1:-$(cd "$(dirname "$0")/../.." && pwd)}
FX=$(mktemp -d /tmp/c06fx.XXXX); export HOME=$FX/home; mkdir -p $HOME
P=$FX/proj; mkdir -p $P/.claude/skills $P/.agents/skills
cp -R $REPO/skills/. $P/.claude/skills/; cp -R $REPO/skills/. $P/.agents/skills/
echo "fixture=$FX"
fail=0
for d in $P/.claude/skills/*/; do
  n=$(basename $d); f=$d/SKILL.md; issues=()
  # frontmatter
  fm_name=$(awk '/^---/{c++;next} c==1 && /^name:/{print $2; exit}' $f)
  [ "$fm_name" = "$n" ] || issues+=("name mismatch: '$fm_name'")
  grep -q '^description:' $f || issues+=("no description")
  # private/host paths
  hits=$(grep -nE "/Users/|/home/[a-z]|/Volumes/|/mnt/user-data|env_01[A-Za-z0-9]+|Wiki/\.claude|str_replace|present_files${PRIVATE_TERMS:+|$PRIVATE_TERMS}" $f | cut -c1-90)
  [ -n "$hits" ] && issues+=("private/host refs: $(echo "$hits" | tr '\n' ' ')")
  # ~/.claude paths absent under fresh HOME
  grep -q '~/\.claude' $f && ! grep -qE 'other hosts|Codex' $f && issues+=("~/.claude path (Claude-only; missing under .agents install)")
  # relative references/ files exist
  for r in $(grep -oE 'references/[A-Za-z0-9._-]+' $f | sort -u); do [ -e $d/$r ] || issues+=("missing $r"); done
  # sibling skill mentions not shipped
  for s in $(grep -oE '`/?[a-z][a-z0-9-]+`' $f | tr -d '`/' | sort -u); do
    [ $n = design ] || [ $n = framer-code-authoring ] && continue  # optional specialists, README-declared with fallback
    case $s in to-wiki|frontend-design|canvas-design|motion) [ -d $P/.claude/skills/$s ] || grep -q 'not shipped in this repo' $f || issues+=("sibling '$s' not shipped");; esac
  done
  # template placeholders documented
  for t in $(ls $d/references/*.html 2>/dev/null); do
    for ph in $(grep -oE '\{\{[A-Z_]+\}\}' $t | sort -u); do grep -qF "$ph" $f $d/references/config.md 2>/dev/null || issues+=("undocumented placeholder $ph"); done
  done
  grep -q 'REPLACE_ME' $d/references/*.md 2>/dev/null && ! grep -q 'REPLACE_ME' $f && issues+=("config REPLACE_ME never referenced by SKILL.md")
  if [ ${#issues[@]} -eq 0 ]; then echo "OK   $n"; else fail=1; echo "FLAG $n"; printf '       - %s\n' "${issues[@]}"; fi
done
# wiki-health.sh: project root IS the wiki (README install)
W=$P; mkdir -p $W/concepts/a $W/raw/a/sources $W/logs
printf -- '---\nconfidence: high\nstatus: active\nrelated:\n  - y\n---\n%0600d\n' 0 > $W/concepts/a/x.md
printf -- '---\nconfidence: high\nstatus: active\n---\n%0600d\n' 0 > $W/concepts/a/y.md
echo '| old.md |' > $W/raw/a/index.md; touch $W/raw/a/sources/old.md $W/raw/a/sources/new-src.md
echo '## 2026-11-27 test' > $W/logs/changelog.md
for loc in .claude .agents; do
  out=$(bash $P/$loc/skills/wiki-ingest/wiki-health.sh 2>&1)
  echo "$out" | grep -q 'NEW: a/new-src.md' && echo "OK   wiki-health ($loc) finds unindexed" || { echo "FLAG wiki-health ($loc) no unindexed detection"; fail=1; }
  echo "$out" | grep -q 'ONE-WAY: x -> y' && echo "OK   wiki-health ($loc) one-way link" || { echo "FLAG wiki-health ($loc) one-way link missed"; fail=1; }
  # SKILL.md's documented Mode A detection pipe
  cmd=$(grep -oE 'wiki-health\.sh \{wiki\} \| [^`]*' $P/$loc/skills/wiki-ingest/SKILL.md | head -1 | sed 's/^wiki-health\.sh {wiki} | //')
  det=$(echo "$out" | eval "$cmd" 2>/dev/null)
  echo "$det" | grep -q 'new-src.md' && echo "OK   documented detection cmd ($loc) lists file" || { echo "FLAG documented detection cmd ($loc) [$cmd] -> '$(echo $det)'"; fail=1; }
done
E=$FX/empty; mkdir -p $E/.claude/skills; cp -R $P/.claude/skills/wiki-ingest $E/.claude/skills/
bash $E/.claude/skills/wiki-ingest/wiki-health.sh >/dev/null 2>&1 && { echo 'FLAG wiki-health exits 0 on non-wiki dir'; fail=1; } || echo 'OK   wiki-health fails loudly on non-wiki dir'
bash $P/.claude/skills/wiki-ingest/wiki-health.sh /nonexistent >/dev/null 2>&1 && { echo 'FLAG wiki-health exits 0 on bad path'; fail=1; } || echo 'OK   wiki-health fails on bad path'
bash -n $P/.claude/skills/wiki-ingest/wiki-health.sh && echo "OK   bash -n wiki-health.sh"
command -v shellcheck >/dev/null && shellcheck -S warning $P/.claude/skills/wiki-ingest/wiki-health.sh | head -20
rm -rf $FX
exit $fail
