#!/usr/bin/env bash
# suthree Profile README 仓库三档门禁（口径对齐 suthree/project-template）：--fast / --skip-db / 默认全量
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 2

mode=full
case " $* " in
  *" --fast "*) mode=fast ;;
  *" --skip-db "*) mode=skip-db ;;
esac
if [ "$mode" = full ] && [ "${SKIP_DB:-0}" = "1" ]; then
  mode=skip-db
fi

for a in "$@"; do
  case "$a" in
    --fast|--skip-db) ;;
    *)
      printf 'unknown argument: %s (supported: --fast, --skip-db)\n' "$a" >&2
      exit 2
      ;;
  esac
done

step=init
trap 'rc=$?; printf "GATE %s @ %s dirty=%s mode=%s step=%s exit=%s\n" "$([ "$rc" -eq 0 ] && echo PASS || echo FAIL)" "$(git rev-parse HEAD 2>/dev/null || echo unknown)" "$([ -n "$(git status --porcelain 2>/dev/null)" ] && echo 1 || echo 0)" "$mode" "$step" "$rc"; exit "$rc"' EXIT

step=hygiene
hygiene=$(command -v check-repo-hygiene || true)
if [ -n "$hygiene" ]; then
  "$hygiene"
fi
git diff --check

step=profile-readme-budget
if [ ! -f README.md ]; then
  printf '[gate FAIL] Missing README.md\n' >&2
  exit 1
fi
lines=$(awk 'END { print NR + 0 }' README.md)
if [ "$lines" -gt 20 ]; then
  printf '[gate FAIL] Profile README exceeds 1-screen 20-line hard cap (got %s lines)\n' "$lines" >&2
  exit 1
fi
if grep -qiE '(shields\.io|github-readme-stats|vercel\.app|\.svg\?)' README.md; then
  printf '[gate FAIL] Forbidden third-party badge or dynamic SVG card detected in README.md\n' >&2
  exit 1
fi

step=desensitize
node scripts/desensitize-scan.mjs

step=all
