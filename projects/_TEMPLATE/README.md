# TeamXX: 프로젝트 이름

> 한 줄 소개: 이 에이전트가 무엇을 하는지 한 문장으로 적어 주세요.

## 👥 팀원

| 이름 | 학번 | GitHub ID | 역할 |
|---|---|---|---|
| 홍길동 | 2026XXXXXX | @github-id | 팀장, 에이전트 설계 |
|  |  |  |  |

## 📌 프로젝트 개요

- **문제 정의**: 어떤 문제를 해결하나요?
- **에이전트의 역할**: 에이전트가 스스로 계획·판단·도구 사용을 하는 부분은 무엇인가요?
- **차별점**: 기존 방법(단순 챗봇, 규칙 기반 등)과 비교해 무엇이 나은가요?

## 🏗️ 시스템 구조

- 사용한 LLM / 프레임워크: (예: Claude API, LangGraph, Google ADK, OpenAI Agents SDK ...)
- 에이전트 구성: (단일 에이전트 / 멀티 에이전트, 각 에이전트의 역할)
- 사용한 도구(Tools) / 외부 API / MCP 서버:
- 메모리 / RAG 구성:

아키텍처 그림이 있다면 `docs/` 에 넣고 아래처럼 링크하세요.

![architecture](docs/architecture.png)

## ⚙️ 실행 방법

```bash
cd src
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt

cp .env.example .env              # .env 에 본인 API 키 입력 (.env 는 절대 커밋하지 마세요)
python main.py
```

필요한 환경 변수:

| 변수 이름 | 설명 |
|---|---|
| `ANTHROPIC_API_KEY` | 예시 |

## 🎬 데모

- 데모 영상: (YouTube / Google Drive 링크)
- 실행 예시 (입력 → 출력):

## 📊 결과 및 평가

- 평가 방법과 결과, 한계점을 적어 주세요.

## 📂 제출물

| 항목 | 위치 |
|---|---|
| 소스 코드 | [`src/`](src/) |
| 발표 자료 (PPTX) | [`presentation/TeamXX_ProjectName_final.pptx`](presentation/) |
| 발표 자료 (PDF) | [`presentation/TeamXX_ProjectName_final.pdf`](presentation/) |
| 보고서 / 기타 | [`docs/`](docs/) |

## 📚 참고 자료

-
