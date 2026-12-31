---
paths:
  - "**/Dockerfile*"
  - "**/.dockerignore"
  - "**/{docker-compose,compose}*.{yml,yaml}"
---

# Docker

- 베이스 이미지는 패치 버전까지 고정한다. 런타임 버전을 바꾸면 린터 · 타입 검사의 대상 버전도 함께 바꾼다.
- 운영 의존성만 설치하고 non-root로 돌린다. 패키지 캐시는 `RUN --mount=type=cache`.
- Dockerfile의 `ENV`는 폴백이다. 실제 값은 compose가 `.env`에서 넣는다.
