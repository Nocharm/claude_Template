---
paths:
  - "**/*.py"
  - "**/requirements*.txt"
  - "**/pyproject.toml"
---

# Python

- 모든 함수 서명에 인자 · 반환 타입. API 경계는 Pydantic, 안쪽 자료는 dataclass.
- 배포 런타임보다 새 문법을 쓰지 않는다. ruff `target-version`을 배포 버전에 맞춘다(로컬이 더 높으면 로컬 검사는 통과하고 배포에서 죽는다).
- async 함수 안의 블로킹 호출은 이벤트 루프 밖으로 뺀다(`asyncio.to_thread` · `run_in_executor`).
- `requirements.txt`는 운영용, `requirements-dev.txt`는 개발용(첫 줄 `-r requirements.txt`). `pyproject.toml`을 쓰는 프로젝트는 그 방식을 따른다. venv는 `.venv/`.
