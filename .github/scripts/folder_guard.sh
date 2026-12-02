#!/usr/bin/env bash
# Folder Guard
#   Each student may change files only under  students/<their-student-id>/
#   The Student ID <-> GitHub ID mapping is in .github/roster.csv (instructor only).
#   Changes outside that folder are automatically restored and the run fails
#   (GitHub e-mails the pusher). The repository owner is not restricted.
#
# usage: folder_guard.sh <before_sha> <after_sha> <actor> <repo_owner>
set -uo pipefail

BEFORE="$1"; AFTER="$2"; ACTOR="$3"; OWNER="$4"
ROSTER=".github/roster.csv"
MAX_MB=50
BOT_NAME="github-actions[bot]"
BOT_EMAIL="41898282+github-actions[bot]@users.noreply.github.com"
SECRET_RE='(sk-ant-[A-Za-z0-9_-]{20,}|sk-(proj-)?[A-Za-z0-9_-]{32,}|AIza[0-9A-Za-z_-]{35}|gh[pousr]_[A-Za-z0-9]{36}|hf_[A-Za-z0-9]{30,}|AKIA[0-9A-Z]{16})'

lc() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }
gq() { git -c core.quotePath=false "$@"; }

errors=0
err()  { echo "::error::$*";   errors=$((errors+1)); }
warn() { echo "::warning::$*"; }

me="$(lc "$ACTOR")"
if [ "$me" = "$(lc "$OWNER")" ] || [ "$ACTOR" = "$BOT_NAME" ]; then
  echo "Push by '$ACTOR' (owner/bot): not restricted."
  exit 0
fi

if [[ "$BEFORE" =~ ^0+$ ]] || ! git cat-file -e "$BEFORE^{commit}" 2>/dev/null; then
  err "Cannot find the previous commit ($BEFORE). Ask the instructor to check this push."
  exit 1
fi

# Roster (student_id,github_id) is read from BEFORE this push, so a push cannot edit its own permissions.
declare -A mine=()
while IFS=, read -r sid gid _ || [ -n "${sid:-}" ]; do
  sid="$(printf '%s' "$sid" | tr -d '[:space:]')"
  gid="$(printf '%s' "${gid:-}" | tr -d '[:space:]')"; gid="${gid#@}"
  [[ "$sid" =~ ^[0-9]+$ ]] || continue
  if [ -n "$gid" ] && [ "$(lc "$gid")" = "$me" ]; then mine["$sid"]=1; fi
done < <(git show "$BEFORE:$ROSTER" 2>/dev/null)

mapfile -t changed < <(gq diff --name-only --no-renames "$BEFORE" "$AFTER")

if [ ${#mine[@]} -gt 0 ]; then
  own_desc="$(printf 'students/%s/ ' "${!mine[@]}")"; own_desc="${own_desc% }"
else
  own_desc="(none)"
  err "GitHub ID '$ACTOR' is not registered in $ROSTER. Send your Student ID and GitHub ID to the instructor."
fi

echo "Pusher         : $ACTOR"
echo "Allowed folder : $own_desc"
echo "Changed files  : ${#changed[@]}"
printf '  %s\n' "${changed[@]}"
echo

allowed=(); violations=()
for f in "${changed[@]}"; do
  if [[ "$f" == students/*/* ]]; then
    d="${f#students/}"; d="${d%%/*}"
    if [ -n "${mine[$d]:-}" ]; then allowed+=("$f"); continue; fi
  fi
  violations+=("$f")
done

# ---- checks on the student's own files (reported, not reverted) ----
for f in "${allowed[@]}"; do
  mode="$(gq ls-tree "$AFTER" -- "$f" | awk '{print $1}')"
  [ -n "$mode" ] || continue                                    # deleted
  if [ "$mode" = "160000" ]; then
    err "'$f' is an embedded git repository (you copied a .git folder). Its files were NOT uploaded. Fix: git rm --cached \"$f\", delete $f/.git, then git add again."
    continue
  fi
  size="$(git cat-file -s "$AFTER:$f")"
  if [ "$size" -gt $((MAX_MB*1024*1024)) ]; then
    err "File is larger than ${MAX_MB}MB ($((size/1024/1024))MB): $f"
  fi
  base="$(basename "$f")"
  case "$base" in
    .env.example|.env.sample|.env.template) ;;
    .env|.env.*|*.pem|*.key|*.p12|*.pfx|credentials.json|client_secret*.json|service-account*.json|token.json)
      err "Secret file uploaded: $f  -> delete it and REVOKE the key immediately." ;;
  esac
  case "$f" in
    */node_modules/*|*/.venv/*|*/venv/*|*/__pycache__/*)
      warn "Do not upload virtual-env/dependency folders: $f" ;;
  esac
  if git cat-file -p "$AFTER:$f" | grep -qIE "$SECRET_RE" 2>/dev/null; then
    err "Possible API key found in: $f  -> remove it, use environment variables, and REVOKE the key immediately."
  fi
done

# ---- restore everything outside the student's folder ----
if [ ${#violations[@]} -gt 0 ]; then
  echo
  for f in "${violations[@]}"; do
    err "Not allowed (outside your folder $own_desc): $f"
  done

  git config user.name  "$BOT_NAME"
  git config user.email "$BOT_EMAIL"
  restored=0
  for attempt in 1 2 3 4 5; do
    git fetch -q origin main && git checkout -q -B main origin/main || { sleep 3; continue; }
    for f in "${violations[@]}"; do
      if git cat-file -e "$BEFORE:$f" 2>/dev/null; then
        git checkout -q "$BEFORE" -- "$f"
      else
        git rm -q --ignore-unmatch -- "$f" >/dev/null
      fi
    done
    if git diff --cached --quiet; then
      echo "Nothing to restore (already restored)."; restored=1; break
    fi
    {
      echo "Folder Guard: restore files changed by @$ACTOR outside $own_desc"
      echo
      echo "Push: ${BEFORE:0:7}..${AFTER:0:7}"
      printf -- '- %s\n' "${violations[@]}"
    } | git commit -q -F -
    if git push -q origin main; then
      echo "Restored ${#violations[@]} file(s) and pushed the fix."; restored=1; break
    fi
    sleep $((attempt*3))
  done
  [ "$restored" = 1 ] || err "Automatic restore failed. The instructor must fix this push manually."
fi

echo
if [ "$errors" -gt 0 ]; then
  echo "❌ $errors problem(s). Read the ::error:: lines above."
  echo "   If files were restored, run 'git pull --rebase' before your next push."
  exit 1
fi
echo "✅ OK: all changes are inside $own_desc"
