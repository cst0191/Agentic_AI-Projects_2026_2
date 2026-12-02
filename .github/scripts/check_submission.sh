#!/usr/bin/env bash
# PR 제출 형식 검사
# usage: check_submission.sh <base_sha> <head_sha>
set -uo pipefail

BASE="$1"
HEAD="$2"
MAX_MB=50
NAME_RE='^Team[0-9]{2}_[A-Za-z0-9_-]+$'

errors=0
warnings=0
err()  { echo "::error::$*";   errors=$((errors+1)); }
warn() { echo "::warning::$*"; warnings=$((warnings+1)); }

mapfile -t changed < <(git -c core.quotePath=false diff --name-only --no-renames "$BASE" "$HEAD")
mapfile -t added_or_modified < <(git -c core.quotePath=false diff --name-only --no-renames --diff-filter=AM "$BASE" "$HEAD")

echo "변경된 파일 (${#changed[@]}개):"
printf '  %s\n' "${changed[@]}"
echo

if [ ${#changed[@]} -eq 0 ]; then
  err "변경된 파일이 없습니다."
  exit 1
fi

# 1. 변경 범위: projects/<팀폴더>/ 하나만
declare -A teams=()
for f in "${changed[@]}"; do
  if [[ "$f" != projects/*/* ]]; then
    err "팀 폴더 밖의 파일은 수정할 수 없습니다: $f"
    continue
  fi
  team="${f#projects/}"; team="${team%%/*}"
  if [ "$team" = "_TEMPLATE" ]; then
    err "_TEMPLATE 폴더는 수정하지 마세요. 복사해서 팀 폴더를 만드세요: $f"
    continue
  fi
  teams["$team"]=1
done

if [ ${#teams[@]} -gt 1 ]; then
  err "한 PR에서는 팀 폴더 하나만 수정할 수 있습니다. 수정된 팀 폴더: ${!teams[*]}"
fi

for team in "${!teams[@]}"; do
  dir="projects/$team"
  echo "== 팀 폴더 검사: $dir"

  # 2. 폴더 이름
  if ! [[ "$team" =~ $NAME_RE ]]; then
    err "폴더 이름 '$team' 이 규칙에 맞지 않습니다. 예: Team03_ResearchAssistantAgent (Team + 두 자리 번호 + _ + 영문 이름, 공백/한글 금지)"
  fi

  # 3. 필수 파일/폴더 (삭제 PR이 아닌 경우)
  if [ ! -d "$dir" ]; then
    warn "$dir 폴더가 삭제되었습니다."
    continue
  fi
  [ -f "$dir/README.md" ] || err "$dir/README.md 가 없습니다. _TEMPLATE/README.md 를 복사해 작성하세요."
  if [ -d "$dir/src" ]; then
    if [ -z "$(find "$dir/src" -type f ! -name '.gitkeep' ! -name '.env.example' -print -quit)" ]; then
      err "$dir/src/ 에 소스 코드가 없습니다."
    fi
  else
    err "$dir/src/ 폴더가 없습니다."
  fi

  # 4. 발표 자료
  if [ -d "$dir/presentation" ]; then
    n_pptx=$(find "$dir/presentation" -type f -iname '*.pptx' | wc -l)
    n_pdf=$(find "$dir/presentation" -type f -iname '*.pdf' | wc -l)
    [ "$n_pptx" -ge 1 ] || warn "$dir/presentation/ 에 .pptx 파일이 없습니다. (최종 제출 시 필수)"
    [ "$n_pdf"  -ge 1 ] || warn "$dir/presentation/ 에 .pdf 파일이 없습니다. (최종 제출 시 필수)"
  else
    warn "$dir/presentation/ 폴더가 없습니다. (최종 제출 시 .pptx, .pdf 필수)"
  fi

  # README 에 TeamXX 자리표시자가 남아 있는지
  if [ -f "$dir/README.md" ] && grep -q '^# TeamXX' "$dir/README.md"; then
    warn "$dir/README.md 제목이 템플릿 그대로입니다. 팀 번호와 프로젝트 이름으로 바꿔 주세요."
  fi
done

# 5. 파일 크기 / 6. 비밀 정보 (추가·수정된 파일만)
for f in "${added_or_modified[@]}"; do
  [ -f "$f" ] || continue
  size=$(stat -c %s "$f")
  if [ "$size" -gt $((MAX_MB*1024*1024)) ]; then
    err "파일이 ${MAX_MB}MB를 넘습니다 ($((size/1024/1024))MB): $f"
  fi

  base="$(basename "$f")"
  case "$base" in
    .env.example|.env.sample|.env.template) ;;
    .env|.env.*|*.pem|*.key|*.p12|*.pfx|credentials.json|client_secret*.json|service-account*.json|token.json)
      err "비밀 정보가 담긴 파일로 보입니다. 삭제하고, 키가 노출되었다면 즉시 폐기(revoke)하세요: $f" ;;
  esac

  case "$f" in
    */node_modules/*|*/.venv/*|*/venv/*|*/__pycache__/*)
      err "가상환경/의존성 폴더는 올리지 마세요: $f" ;;
  esac

  # 흔한 API 키 패턴 (텍스트 파일만)
  if grep -Iq . "$f" 2>/dev/null; then
    if grep -nE '(sk-ant-[A-Za-z0-9_-]{20,}|sk-(proj-)?[A-Za-z0-9]{32,}|AIza[0-9A-Za-z_-]{35}|ghp_[A-Za-z0-9]{36}|hf_[A-Za-z0-9]{30,})' "$f" >/dev/null; then
      err "API 키로 보이는 문자열이 있습니다. 코드에서 제거하고 환경 변수를 사용하세요. 키는 즉시 폐기(revoke)하세요: $f"
    fi
  fi
done

echo
echo "결과: 오류 ${errors}개, 경고 ${warnings}개"
if [ "$errors" -gt 0 ]; then
  echo "❌ 제출 형식 오류가 있습니다. 위 ::error:: 메시지를 확인하고 같은 브랜치에 수정 커밋을 push 하세요."
  exit 1
fi
echo "✅ 제출 형식 검사 통과"
