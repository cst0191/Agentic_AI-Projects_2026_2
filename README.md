# Agentic AI Term Projects (2026-2)

2026학년도 2학기 **Agentic AI** 수업 Term Project 제출 저장소입니다.
각 팀은 이 저장소에 **소스 코드**와 **발표 자료(.pptx, .pdf)** 를 업로드합니다.

---

## 📁 저장소 구조

```
Agentic_AI-Projects_2026_2/
├── README.md                  ← 지금 보고 있는 제출 안내
├── projects/
│   ├── _TEMPLATE/             ← 복사해서 쓰는 팀 폴더 템플릿 (수정 금지)
│   ├── Team01_TravelPlannerAgent/
│   ├── Team02_CodeReviewAgent/
│   └── ...
└── .github/                   ← PR 템플릿, 제출 형식 자동 검사
```

각 팀 폴더는 다음 구조를 따릅니다.

```
projects/TeamXX_ProjectName/
├── README.md          ← 프로젝트 소개, 팀원, 실행 방법 (필수)
├── src/               ← 소스 코드 (필수)
├── presentation/      ← 발표 자료 .pptx 및 .pdf (필수)
└── docs/              ← 보고서, 데모 영상 링크, 아키텍처 그림 등 (선택)
```

### 폴더 이름 규칙

`Team<두 자리 팀 번호>_<프로젝트 이름(영문)>`

- ✅ `Team03_ResearchAssistantAgent`, `Team11_multi-agent-tutor`
- ❌ `team3`, `3조_연구도우미`, `Team03 Research Agent` (공백·한글 사용 금지)

### 발표 자료 파일 이름 규칙

`TeamXX_ProjectName_<final|proposal|midterm>.<pptx|pdf>`

- 예: `Team03_ResearchAssistantAgent_final.pptx`, `Team03_ResearchAssistantAgent_final.pdf`
- **.pptx와 .pdf를 모두** 올려 주세요. (PDF는 폰트 깨짐 없이 열람하기 위해 필요합니다.)

---

## 🚀 제출 방법 (Fork → Pull Request)

> 팀당 **대표 1명**이 아래 과정을 진행합니다. 다른 팀원은 대표의 fork에 collaborator로 참여하면 함께 작업할 수 있습니다.

### 방법 A. 웹 브라우저만으로 제출 (Git이 익숙하지 않은 경우)

1. 이 저장소 오른쪽 위 **Fork** 버튼 클릭 → 내 계정에 복사본 생성
2. 내 fork에서 **Add file → Create new file** 클릭
3. 파일 이름 칸에 `projects/Team03_ResearchAssistantAgent/README.md` 처럼 입력
   (`/` 를 입력하면 폴더가 자동 생성됩니다)
4. [`projects/_TEMPLATE/README.md`](projects/_TEMPLATE/README.md) 내용을 복사해 붙여넣고 작성 → **Commit changes**
5. 생성된 팀 폴더로 이동 → **Add file → Upload files** 로 소스 코드와 발표 자료 업로드
   - 업로드 화면에 폴더를 통째로 드래그하면 하위 폴더 구조가 유지됩니다.
   - 소스 코드는 `src/`, 발표 자료는 `presentation/` 폴더에 들어가도록 해 주세요.
6. 내 fork 메인 화면에서 **Contribute → Open pull request** 클릭
7. PR 제목: `[Team03] ResearchAssistantAgent 최종 제출` → 체크리스트 작성 후 **Create pull request**

### 방법 B. Git 명령어로 제출

```bash
# 1. GitHub에서 Fork 후, 내 fork를 clone
git clone https://github.com/<내-GitHub-ID>/Agentic_AI-Projects_2026_2.git
cd Agentic_AI-Projects_2026_2

# 2. 원본 저장소를 upstream으로 등록 (최신 내용 동기화용)
git remote add upstream https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2.git

# 3. 작업 브랜치 생성
git checkout -b team03-submission

# 4. 템플릿을 복사해 팀 폴더 생성
cp -r projects/_TEMPLATE projects/Team03_ResearchAssistantAgent
#   (Windows PowerShell: Copy-Item -Recurse projects/_TEMPLATE projects/Team03_ResearchAssistantAgent)

# 5. 소스 코드와 발표 자료를 넣고 README 작성 후 커밋
git add projects/Team03_ResearchAssistantAgent
git commit -m "[Team03] ResearchAssistantAgent 최종 제출"

# 6. 내 fork에 push
git push origin team03-submission
```

7. GitHub의 내 fork 페이지에서 **Compare & pull request** 클릭 → PR 생성

### 제출 후 수정하려면?

PR이 아직 merge되지 않았다면, **같은 브랜치에 다시 commit/push** 하면 PR에 자동 반영됩니다. 새 PR을 만들 필요가 없습니다.
이미 merge된 후 수정이 필요하면, upstream을 동기화한 뒤 새 PR을 올려 주세요.

```bash
git fetch upstream
git checkout main && git merge upstream/main
git checkout -b team03-fix
# 수정 후 commit & push → 새 PR
```

---

## ✅ 자동 검사 (GitHub Actions)

PR을 올리면 **Submission Check** 가 자동으로 실행됩니다. ❌ 가 뜨면 PR 페이지의 **Details** 를 눌러 원인을 확인하고 수정해 주세요.

| 검사 항목 | 기준 |
|---|---|
| 변경 범위 | 본인 팀 폴더 `projects/TeamXX_.../` **하나만** 수정 (다른 팀 폴더, 루트 파일, `_TEMPLATE` 수정 금지) |
| 폴더 이름 | `TeamXX_ProjectName` 형식 |
| 필수 파일 | `README.md`, `src/`, `presentation/` 존재 |
| 발표 자료 | `presentation/` 에 `.pptx`, `.pdf` 각 1개 이상 (없으면 경고) |
| 파일 크기 | 파일 1개당 **50MB 이하** |
| 보안 | `.env`, API 키 파일, 인증서 등 업로드 금지 |

---

## ⚠️ 주의 사항

- **API 키 / 비밀번호를 절대 올리지 마세요.** (OpenAI, Anthropic, Google 등)
  - 코드에서는 환경 변수로 읽고, `.env.example` 에 변수 **이름만** 적어 두세요.
  - 실수로 올렸다면 **즉시 해당 키를 폐기(revoke)** 하고 새로 발급하세요. 커밋을 지워도 기록에 남습니다.
- **큰 파일은 올리지 마세요.** 가상환경(`venv/`, `.venv/`), `node_modules/`, 모델 가중치, 대용량 데이터셋은 제외하고
  `requirements.txt` / `package.json` 과 다운로드 방법만 README에 적어 주세요.
- 50MB를 넘는 발표 자료는 PDF 압축 후 업로드하거나, 데모 영상은 YouTube/Google Drive 링크를 `docs/` 또는 README에 적어 주세요.
- 다른 팀의 폴더는 수정하지 마세요.

---

## 📅 일정

| 항목 | 마감 |
|---|---|
| 제안서 (proposal) | TBD |
| 중간 발표 (midterm) | TBD |
| 최종 제출 (final: 코드 + 발표 자료) | TBD |

문의: 수업 게시판 또는 이 저장소의 **Issues** 탭을 이용해 주세요.
