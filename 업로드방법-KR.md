# 업로드 방법 (학생용)

[English](HowToUpload-EN.md) | **한국어**

> **핵심 요약**
> - 내 폴더는 **`students/<내-학번>/`** 입니다. 17명의 학번 폴더가 이미 만들어져 있습니다.
> - 따로 등록할 필요가 없습니다. **내 학번 폴더에 처음 업로드한 GitHub 계정이 그 폴더의 주인으로 자동 등록**됩니다.
> - 이후에는 그 계정으로 내 폴더를 몇 번이든 업데이트할 수 있고, 다른 학생 폴더는 바꿀 수 없습니다.

---

## 1. 준비 (처음 한 번)

1. **GitHub 계정**을 준비합니다. 없으면 <https://github.com/signup> 에서 가입합니다. (학교 이메일 사용 권장)
2. 교수자가 보낸 **Collaborator 초대를 수락**합니다.
   - 초대 메일의 링크를 누르거나, 로그인한 상태로 <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/invitations> 에 접속해 **Accept invitation** 을 누릅니다.
   - 초대를 수락하지 않으면 업로드할 수 없습니다.
3. ⚠️ **첫 업로드는 반드시 내 학번 폴더에만** 하세요.
   첫 업로드가 곧 등록입니다. 다른 학번 폴더에 처음 올리면 그 폴더가 내 계정에 연결되어, 원래 주인이 업로드할 수 없게 됩니다. 실수했다면 바로 교수자에게 알려 주세요.

업로드 방법은 두 가지입니다. **편한 방법 하나**를 고르세요.

| | 방법 A. 웹 브라우저 | 방법 B. Git 명령어 |
|---|---|---|
| 필요한 것 | 브라우저만 | Git 설치 |
| 적합한 경우 | 파일 수가 적을 때, Git이 처음일 때 | 파일이 많을 때, 자주 업데이트할 때 |
| 제한 | 한 번에 파일 100개, 파일당 25MB | 파일당 50MB (이 저장소 규칙) |

---

## 2. 방법 A: 웹 브라우저로 업로드

1. GitHub에 로그인한 상태로 내 폴더를 엽니다. (`<학번>` 을 내 학번으로 바꾸세요)

   `https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students/<학번>`

2. 넣을 위치로 이동합니다. 소스 코드는 `src`, 발표 자료는 `presentation` 폴더를 눌러 들어갑니다.
3. 오른쪽 위 **Add file → Upload files** 를 누릅니다.
4. 파일이나 폴더를 화면에 **끌어다 놓습니다.** 폴더를 끌어다 놓으면 하위 폴더 구조가 그대로 유지됩니다.
   - 원래 프로젝트 폴더의 **`.git`, `venv`, `.venv`, `node_modules`, `.env` 는 빼고** 올리세요.
5. 아래 **Commit changes** 칸에 메시지(예: `1002588004: upload slides`)를 적고,
   **Commit directly to the `main` branch** 가 선택된 상태에서 **Commit changes** 를 누릅니다.
6. 1분 정도 뒤 결과를 확인합니다 ([6장](#6-업로드-후-확인)).

**수정·삭제하기**
- 파일 내용 고치기: 파일을 열고 연필(✏️ **Edit**) 아이콘 → 수정 → **Commit changes**
- 새 버전으로 바꾸기: 같은 이름의 파일을 **Upload files** 로 다시 올리면 덮어씁니다.
- 파일 삭제: 파일을 열고 오른쪽 위 **⋯ → Delete file** → **Commit changes**

---

## 3. 방법 B: Git 명령어로 업로드

### 3-1. Git 설치와 설정 (처음 한 번)

1. <https://git-scm.com/downloads> 에서 Git을 설치합니다. (Windows는 기본 옵션 그대로)
   **2.27 이상**이어야 합니다. `git --version` 으로 확인하세요.
2. 이름과 이메일을 설정합니다.

   ```bash
   git config --global user.name  "Hong Gildong"
   git config --global user.email "본인-GitHub-이메일@example.com"
   git config --global pull.rebase true
   ```

### 3-2. 처음 업로드

모든 학생의 파일을 받으면 용량이 커지므로, **내 학번 폴더만** 받습니다(sparse checkout).
아래 `<학번>` 은 내 학번(예: `1002588004`)으로 바꿔 입력하세요.

```bash
# (1) 저장소를 가볍게 clone
git clone --filter=blob:none --sparse https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2.git
cd Agentic_AI-Projects_2026_2

# (2) 내 학번 폴더만 받도록 설정
git sparse-checkout set students/<학번>
```

(3) 내 PC의 **프로젝트 폴더 내용 전체**를 `students/<학번>/` 안에 복사합니다. 소스 코드는 `src/`, 발표 자료는 `presentation/` 에 넣습니다. 파일 탐색기로 끌어다 놓아도 됩니다.

> ⚠️ 원래 프로젝트 폴더의 숨김 폴더 **`.git`** 은 **복사하지 마세요.** 복사하면 파일이 실제로 올라가지 않습니다.

(4) 커밋하고 push 합니다.

```bash
git add students/<학번>
git commit -m "<학번>: first upload"
git pull --rebase
git push
```

처음 push 할 때 GitHub 로그인 창이 뜨면 **초대를 수락한 그 계정**으로 로그인합니다. (Windows는 Git Credential Manager가 자동으로 처리합니다.)

### 3-3. 계속 업데이트하기

```bash
cd Agentic_AI-Projects_2026_2
git pull --rebase                 # 먼저 최신 상태로
# ... students/<학번>/ 안의 파일 수정 ...
git add students/<학번>
git commit -m "<학번>: update"
git push
```

`git push` 가 `rejected (fetch first)` 로 거부되면 그 사이 다른 학생이 push 한 것입니다. `git pull --rebase` 후 다시 `git push` 하세요. 각자 자기 폴더만 바꾸므로 충돌은 생기지 않습니다.

---

## 4. 내 폴더 구조

```
students/<학번>/
├── README-KR.md     ← 프로젝트 소개, 실행 방법 (한국어)
├── README-EN.md     ← 같은 내용 (영어). 둘 중 하나만 써도 되고, 안 쓰는 파일은 지워도 됩니다
├── src/             ← 소스 코드 (requirements.txt 또는 package.json, .env.example 포함)
├── presentation/    ← 발표 자료 .pptx 와 .pdf
├── docs/            ← 설명 문서 (.md): 기능, SW 구조, 컴파일, 실행, 참고 문헌
├── execution_files/ ← 실행 파일 (빌드 결과물)
└── others/          ← 기타 파일 (압축 파일, 샘플 데이터 등)
```

- 발표 자료 파일 이름: `<학번>_final.pptx`, `<학번>_final.pdf` (제안서·중간 발표는 `_proposal`, `_midterm`)
- **.pptx 와 .pdf 를 모두** 올려 주세요.
- 각 폴더에 무엇을 올리는지, `docs/` 에 어떤 문서를 쓰는지는 [README-KR.md](README-KR.md#내-폴더-구조) 를 보세요.
- `.gitkeep` 은 빈 폴더를 유지하기 위한 파일입니다. 지워도 되고 그대로 두어도 됩니다.

---

## 5. 다른 학생의 폴더 내려받기 (선택)

**웹에서**: <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students> 에서 학번 폴더를 열고, 파일을 눌러 다운로드(**Download raw file**) 버튼을 누릅니다.

**Git으로** (방법 B로 clone 한 경우):

```bash
# 원하는 학생 폴더 추가로 받기 (여러 명 가능)
git sparse-checkout add students/<다른-학번> students/<또-다른-학번>
git pull

# 지금 받고 있는 폴더 목록
git sparse-checkout list

# 다시 내 폴더만 남기기
git sparse-checkout set students/<학번>
```

받은 폴더는 이후 `git pull` 할 때마다 최신 상태로 업데이트됩니다. 다른 학생의 폴더는 **읽기만** 하세요. 바꿔서 올려도 자동으로 되돌려집니다.

---

## 6. 업로드 후 확인

1. [Actions 탭](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/actions)을 엽니다. 맨 위에 내 업로드(커밋 메시지)가 보입니다.
2. ✅ 이면 정상입니다. 첫 업로드라면 잠시 뒤 `Folder Guard: register @<내-계정> to students/<학번>/` 커밋이 자동으로 추가됩니다. 이것이 등록 완료 표시입니다.
3. ❌ 이면 항목을 눌러 빨간색 오류 메시지를 읽고 아래 표를 참고하세요. 실패 알림 메일도 갑니다.

| 상황 | 결과 |
|---|---|
| 내 학번 폴더 안만 변경 | ✅ 통과 (첫 업로드면 자동 등록) |
| 다른 학생 폴더나 루트 파일을 변경 | ❌ 그 변경만 **자동으로 되돌려짐** (내 폴더 변경은 유지) |
| 이미 다른 계정에 등록된 학번 폴더에 첫 업로드 | ❌ 전부 되돌려짐 → 교수자에게 문의 |
| 첫 업로드에서 학번 폴더 여러 개를 변경 | ❌ 전부 되돌려짐 → 내 폴더만 다시 업로드 |
| `.env`, 키 파일, API 키 문자열 포함 | ❌ 실패 표시 (직접 삭제하고 **키를 즉시 폐기**) |
| 50MB가 넘는 파일, `.git` 폴더 포함 | ❌ 실패 표시 |

방법 B 사용자는 되돌림이 일어났다면 다음 작업 전에 **`git pull --rebase`** 를 하세요.

---

## 7. 주의 사항

- **API 키와 비밀번호는 절대 올리지 마세요.** 코드에서는 환경 변수로 읽고, `.env.example` 에 변수 **이름만** 적습니다.
  실수로 올렸다면 지워도 기록에 남으므로 **즉시 해당 키를 폐기(revoke)** 하고 새로 발급하세요.
- `venv/`, `.venv/`, `node_modules/`, 모델 가중치, 대용량 데이터셋은 올리지 마세요. `requirements.txt` 와 다운로드 방법만 README에 적습니다.
- 데모 영상은 YouTube나 Google Drive 링크로 README에 적습니다.
- `git push --force` 는 사용하지 마세요. 차단되어 있습니다.

---

## 8. 문제 해결

| 증상 | 해결 |
|---|---|
| 웹에 **Add file** 버튼이 없음 / push 시 `403`, `Permission denied` | Collaborator 초대를 수락했는지, 그 계정으로 로그인했는지 확인하세요. |
| `is already registered to another GitHub account` | 내 학번 폴더에 다른 계정이 먼저 올렸습니다. 교수자에게 알려 주세요. |
| 내 계정이 다른 학번 폴더에 잘못 등록됨 | 교수자에게 알려 주세요. 교수자가 등록을 고쳐 줍니다. |
| `Authentication failed` | 비밀번호 대신 브라우저 로그인 또는 [Personal Access Token](https://github.com/settings/tokens)을 사용하세요. |
| `The following paths ... are outside your sparse-checkout definition` | `git sparse-checkout add students/<학번>` 후 다시 `git add` 하세요. |
| `rejected ... (fetch first)` | `git pull --rebase` 후 `git push` 하세요. |
| 내 파일이 GitHub에 안 보이고 폴더 아이콘에 화살표가 있음 | `.git` 폴더를 복사한 경우입니다. `git rm --cached students/<학번>/<폴더>` → 그 폴더 안의 `.git` 삭제 → 다시 `git add`, `commit`, `push`. |

문의는 수업 게시판 또는 이 저장소의 [Issues](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/issues) 탭을 이용해 주세요.
