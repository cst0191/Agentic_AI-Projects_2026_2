# Agentic AI Term Project 제출 안내 (학생용)

[English](README-EN.md) | **한국어**

이 저장소에는 **학생별 학번 폴더**가 이미 만들어져 있습니다. 본인 학번 폴더에 Term Project의 **소스 코드**와 **발표 자료(.pptx, .pdf)** 를 넣고 `git push` 로 제출합니다. Pull Request는 필요 없습니다.

- 본인 학번 폴더 `students/<본인-학번>/` 에만 쓸 수 있습니다.
- 마감 전까지 언제든지 다시 push 해서 **계속 업데이트**할 수 있습니다.
- 다른 학생의 폴더는 **원하는 것만 골라서 내려받을(pull) 수** 있습니다.

---

## 1. 준비 (처음 한 번)

1. **GitHub 계정**을 만들고, **학번과 GitHub ID**를 교수자에게 제출합니다.
   교수자가 이 두 가지를 연결해 두어야 내 학번 폴더에 push 할 수 있습니다.
2. 교수자가 보낸 **Collaborator 초대를 수락**합니다.
   - 이메일의 초대 링크를 누르거나 <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/invitations> 에 접속해 **Accept invitation** 을 누릅니다.
   - 수락하지 않으면 push 할 때 `403 Permission denied` 오류가 납니다.
3. **Git 설치**: <https://git-scm.com/downloads> (Windows는 기본 옵션으로 설치하면 됩니다.)
   Git 버전은 **2.27 이상**이어야 합니다. `git --version` 으로 확인하세요.
4. Git에 이름과 이메일을 등록합니다.

   ```bash
   git config --global user.name  "Hong Gildong"
   git config --global user.email "본인-GitHub-이메일@example.com"
   git config --global pull.rebase true
   ```

> 처음 push 할 때 GitHub 로그인 창이 뜨면 브라우저로 로그인하면 됩니다. (Windows는 Git Credential Manager가 자동으로 처리합니다.)
> 반드시 교수자에게 알려 준 **그 GitHub 계정**으로 로그인하세요. 다른 계정으로 push 하면 변경이 되돌려집니다.

---

## 2. 내 폴더 구조

본인 학번 폴더에는 아래 구조가 미리 들어 있습니다.

```
students/<본인-학번>/
├── README-KR.md     ← 프로젝트 소개, 실행 방법 (한국어)
├── README-EN.md     ← 같은 내용 (영어). 둘 중 하나만 써도 되고, 안 쓰는 파일은 지워도 됩니다
├── src/             ← 소스 코드 (requirements.txt 또는 package.json, .env.example 포함)
├── presentation/    ← 발표 자료 .pptx 와 .pdf
└── docs/            ← 보고서, 아키텍처 그림, 데모 영상 링크 등 (선택)
```

- 발표 자료 파일 이름: `<학번>_final.pptx`, `<학번>_final.pdf`
  (제안서·중간 발표는 `_proposal`, `_midterm`)
- **.pptx 와 .pdf 를 모두** 올려 주세요.
- 비어 있는 폴더를 유지하기 위한 `.gitkeep` 파일은 지워도 되고 그대로 두어도 됩니다.

---

## 3. 처음 제출하기

다른 학생들의 파일까지 모두 받으면 용량이 커지므로, **sparse checkout** 으로 내 폴더만 받습니다.
아래에서 `<학번>` 은 본인 학번(예: `1002588004`)으로 바꿔 입력하세요.

```bash
# (1) 저장소를 "내용 없이" 가볍게 clone
git clone --filter=blob:none --sparse https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2.git
cd Agentic_AI-Projects_2026_2

# (2) 내 학번 폴더만 받도록 설정
git sparse-checkout set students/<학번>
```

(3) 개인 PC에 있는 **프로젝트 폴더 내용 전체**를 `students/<학번>/` 안에 복사합니다. 소스 코드는 `src/`, 발표 자료는 `presentation/` 에 넣습니다. 파일 탐색기로 끌어다 놓아도 됩니다.

> ⚠️ 원래 프로젝트 폴더에 숨김 폴더 **`.git`** 이 있다면 **복사하지 마세요.** 복사하면 파일이 업로드되지 않습니다.

(4) 커밋하고 push 합니다.

```bash
git add students/<학번>
git commit -m "<학번>: first submission"
git pull --rebase
git push
```

(5) 확인: `https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students/<학번>` 에서 내 파일이 보이는지 확인합니다.
[Actions 탭](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/actions)에서 내 push 옆에 ✅ 가 표시되면 정상입니다.

---

## 4. 계속 업데이트하기

마감 전까지 몇 번이든 수정해서 다시 올릴 수 있습니다.

```bash
cd Agentic_AI-Projects_2026_2
git pull --rebase                 # 먼저 최신 상태로
# ... students/<학번>/ 안의 파일 수정 ...
git add students/<학번>
git commit -m "<학번>: update slides"
git push
```

`git push` 가 `rejected (fetch first)` 또는 `non-fast-forward` 로 거부되면, 그 사이 다른 학생이 push 한 것입니다. `git pull --rebase` 를 한 번 더 하고 다시 `git push` 하세요. 각자 자기 폴더만 수정하므로 충돌은 생기지 않습니다.

---

## 5. 다른 학생의 폴더 내려받기 (선택)

```bash
# 원하는 학생 폴더 추가로 받기 (여러 명 가능)
git sparse-checkout add students/<다른-학번> students/<또-다른-학번>

# 지금 받고 있는 폴더 목록
git sparse-checkout list

# 다시 내 폴더만 남기기
git sparse-checkout set students/<학번>
```

- 학번 폴더 목록은 <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students> 에서 볼 수 있습니다.
- 받은 폴더는 이후 `git pull` 할 때마다 함께 최신 상태로 업데이트됩니다.
- 다른 학생의 폴더는 **읽기만** 하세요. 수정해서 push 해도 자동으로 되돌려집니다.

> 파일 하나만 볼 때는 GitHub 웹에서 해당 파일을 열고 다운로드(**Download raw file**) 버튼을 눌러도 됩니다.

---

## 6. 자동 검사 (Folder Guard)

push 할 때마다 GitHub Actions가 자동으로 검사합니다. push 한 GitHub 계정을 교수자가 등록한 학번과 맞춰 봅니다.

| 상황 | 결과 |
|---|---|
| `students/<본인-학번>/` 안만 변경 | ✅ 통과 |
| 다른 학생 폴더나 루트 파일 등을 변경 | ❌ 해당 변경을 **자동으로 되돌리는 커밋**이 추가되고, 본인에게 실패 알림 메일이 갑니다 (본인 폴더 변경은 유지) |
| 교수자에게 등록되지 않은 GitHub 계정으로 push | ❌ 모든 변경이 되돌려집니다 → 교수자에게 학번과 GitHub ID를 알려 주세요 |
| `.env`, 키 파일, API 키 문자열이 포함됨 | ❌ 실패 표시 (자동 삭제는 하지 않음 → 직접 삭제하고 **키를 즉시 폐기**) |
| 50MB가 넘는 파일 | ❌ 실패 표시 |
| `.git` 폴더를 같이 복사함 | ❌ 실패 표시 (파일이 실제로 올라가지 않음) |

자동으로 되돌려졌다면, 다음 작업 전에 **반드시 `git pull --rebase`** 를 하세요.
누가 무엇을 push 했는지는 모두 기록에 남습니다.

---

## 7. 주의 사항

- **API 키와 비밀번호는 절대 올리지 마세요.** 코드에서는 환경 변수로 읽고, `.env.example` 에 변수 **이름만** 적어 둡니다.
  실수로 올렸다면 커밋을 지워도 기록에 남으므로 **즉시 해당 키를 폐기(revoke)** 하고 새로 발급하세요.
- `venv/`, `.venv/`, `node_modules/`, 모델 가중치, 대용량 데이터셋은 올리지 마세요. `requirements.txt` 와 다운로드 방법만 README에 적습니다.
- 파일 하나당 **50MB 이하**로 올려 주세요. 데모 영상은 YouTube나 Google Drive 링크로 README에 적습니다.
- `git push --force` 는 사용하지 마세요. 차단되어 있습니다.

---

## 8. 문제 해결

| 증상 | 해결 |
|---|---|
| `remote: Permission to ... denied` / `403` | Collaborator 초대를 수락했는지 확인하세요 (1장 2번). |
| push는 됐는데 ❌ 와 함께 `is not registered` 오류 | 교수자가 아직 내 GitHub ID를 등록하지 않았거나 다른 계정으로 push 했습니다. 교수자에게 학번과 GitHub ID를 알려 주세요. |
| `Authentication failed` | 비밀번호 대신 브라우저 로그인 또는 [Personal Access Token](https://github.com/settings/tokens)을 사용하세요. |
| `The following paths ... are outside your sparse-checkout definition` | `git sparse-checkout add students/<학번>` 를 실행한 뒤 다시 `git add` 하세요. |
| `rejected ... (fetch first)` | `git pull --rebase` 를 한 뒤 `git push` 하세요. |
| 내 파일이 GitHub에 안 보이고 폴더 아이콘에 화살표가 있음 | `.git` 폴더를 복사한 경우입니다. `git rm --cached students/<학번>/<폴더>` → 그 폴더 안의 `.git` 삭제 → 다시 `git add`, `commit`, `push`. |
| 실수로 다른 폴더를 수정해서 되돌려짐 | `git pull --rebase` 로 되돌림 커밋을 받은 뒤, 내 폴더에서만 작업하세요. |

---

## 9. 일정

| 항목 | 마감 |
|---|---|
| 제안서 (proposal) | TBD |
| 중간 발표 (midterm) | TBD |
| 최종 제출 (final: 코드 + 발표 자료) | TBD |

문의는 수업 게시판 또는 이 저장소의 [Issues](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/issues) 탭을 이용해 주세요.
