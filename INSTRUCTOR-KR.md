# 교수자 설정 안내

[English](INSTRUCTOR-EN.md) | **한국어**

학생들이 이 저장소에 직접 push 하되, **본인 폴더 `students/<GitHub-ID>/` 만** 바꿀 수 있도록 하는 설정입니다.

## 동작 방식과 한계

GitHub에는 "사용자 A는 폴더 A에만 push 가능"처럼 **폴더 단위로 push 권한을 거는 기능이 없습니다.** 그래서 다음 두 가지를 조합합니다.

1. **Collaborator(Write 권한)** 로 학생을 초대 → 학생이 저장소에 직접 push 가능
2. **Folder Guard** ([.github/workflows/folder-guard.yml](.github/workflows/folder-guard.yml)) → push 직후 GitHub Actions가
   push 한 사람(`github.actor`, 위조 불가)의 ID와 변경된 경로를 비교해서 **본인 폴더 밖의 변경을 자동으로 되돌리는 커밋**을 만들고, 실패 메일을 보냅니다.

즉, 다른 학생 폴더를 바꾸는 push 자체를 막는 것이 아니라 **push 직후(보통 30초 안에) 원상 복구**합니다. 기록은 모두 남습니다.

- 교수자(저장소 소유자)의 push는 검사하지 않습니다.
- Guard 스크립트는 **push 이전 버전**을 사용하므로, 학생이 스크립트를 고쳐서 검사를 피할 수는 없습니다(고친 내용은 되돌려집니다).
- 단, 학생이 **workflow 파일(`.github/workflows/folder-guard.yml`) 자체를 지우거나 바꾸면** 그 push에서는 Guard가 실행되지 않을 수 있습니다. 아래 5장의 선택 설정으로 막을 수 있고, 막지 않더라도 커밋 기록과 [Activity](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/activity)에 누가 했는지 남습니다.

---

## 1. 학생 GitHub ID 수집

- 설문(Google Form 등)으로 **학번 ↔ GitHub ID** 를 받아 **교수자만 보관**하세요.
- 저장소가 **Public** 이므로 학번이나 실명은 저장소에 올리지 않습니다. 학생 폴더 이름은 GitHub ID만 씁니다.

## 2. 학생을 Collaborator로 초대

### 웹에서 한 명씩

**Settings → Collaborators → Add people** → GitHub ID 입력 → 초대.
개인 계정 저장소의 Collaborator는 항상 Write 권한을 갖습니다.

### 여러 명을 한꺼번에 (GitHub CLI)

`students.txt` 에 GitHub ID를 한 줄에 하나씩 적고 다음을 실행합니다. ([GitHub CLI](https://cli.github.com/) 설치 후 `gh auth login` 필요)

```bash
# Git Bash / macOS / Linux
while read -r u; do
  [ -n "$u" ] && gh api -X PUT "repos/cstpeace0191/Agentic_AI-Projects_2026_2/collaborators/$u" --silent && echo "invited $u"
done < students.txt
```

```powershell
# Windows PowerShell
Get-Content students.txt | Where-Object { $_.Trim() } | ForEach-Object {
  gh api -X PUT "repos/cstpeace0191/Agentic_AI-Projects_2026_2/collaborators/$($_.Trim())" --silent
  "invited $_"
}
```

> `students.txt` 는 이 저장소에 커밋하지 마세요.

초대는 **7일 후 만료**됩니다. 수락하지 않은 학생은 **Settings → Collaborators** 에서 다시 초대하세요.

## 3. main 브랜치 보호 (필수)

force push를 막지 않으면 학생이 이력을 덮어쓸 수 있습니다.

**Settings → Rules → Rulesets → New ruleset → New branch ruleset**

| 항목 | 값 |
|---|---|
| Ruleset name | `protect-main` |
| Enforcement status | **Active** |
| Target branches | **Add target → Include default branch** |
| Rules | ✅ **Restrict deletions**, ✅ **Block force pushes** |

- **Require a pull request before merging 은 켜지 마세요.** 켜면 학생의 직접 push가 막힙니다.
- Bypass list는 비워 둡니다. (Folder Guard의 되돌림 커밋은 일반 push라서 영향 없습니다.)

## 4. 다른 브랜치 생성 막기 (권장)

학생이 `main` 외의 브랜치를 만들면 Guard가 검사하지 않습니다.

**New branch ruleset**

| 항목 | 값 |
|---|---|
| Ruleset name | `no-extra-branches` |
| Enforcement status | **Active** |
| Bypass list | **Add bypass → Repository admin** |
| Target branches | **Add target → Include all branches** |
| Rules | ✅ **Restrict creations**, ✅ **Restrict deletions** |

## 5. workflow 파일 보호 (선택, 요금제에 따라 가능)

**Settings → Rules → Rulesets → New ruleset** 메뉴에 **New push ruleset** 이 보이면 설정할 수 있습니다.

| 항목 | 값 |
|---|---|
| Ruleset name | `protect-github-folder` |
| Bypass list | **Repository admin** |
| Rules | ✅ **Restrict file paths** → `.github/**` |

이 메뉴가 없다면 생략해도 됩니다. Guard가 `.github/` 변경도 되돌리고, 기록이 남기 때문입니다.

## 6. Actions 설정 확인

**Settings → Actions → General**

- **Actions permissions**: "Allow all actions and reusable workflows" (또는 GitHub 제공 actions 허용)
- Workflow 파일에 `permissions: contents: write` 가 명시되어 있어 **Workflow permissions** 는 기본값 그대로 두어도 됩니다.

설정 후 [Actions 탭](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/actions)에서 **Folder Guard** 실행 기록을 볼 수 있습니다. 되돌림이 일어난 push는 ❌ 로 표시됩니다.

---

## 7. 제출물 확인 및 다운로드

- 웹: <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students>
- 전체 내려받기: `git clone https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2.git`
- 학생별 마지막 push 시각:

  ```bash
  for d in students/*/; do
    printf '%-30s %s\n' "$d" "$(git log -1 --format='%ci  %an' -- "$d")"
  done
  ```

## 8. 마감 처리

1. **마감 시점 스냅샷 태그**를 남깁니다. 이후 변경이 있어도 마감본을 확인할 수 있습니다.

   ```bash
   git pull
   git tag final-deadline
   git push origin final-deadline
   ```

   학생 폴더의 마감본 보기: `git diff final-deadline main -- students/<ID>` 또는 웹에서 `tree/final-deadline/students/<ID>`

2. **제출 잠그기**: New branch ruleset `freeze-main` → Target: default branch → ✅ **Restrict updates** → Bypass list: **Repository admin**.
   다시 열려면 이 ruleset의 Enforcement를 **Disabled** 로 바꿉니다.

3. 학기가 끝나면 **Settings → Collaborators** 에서 학생들을 제거합니다.

## 9. 되돌림이 잘못되었을 때

Guard가 만든 되돌림 커밋(`Folder Guard: restore files changed by @...`)을 취소하려면 교수자가 직접 revert 합니다. 교수자의 push는 검사 대상이 아닙니다.

```bash
git pull
git revert <되돌림-커밋-SHA>
git push
```
