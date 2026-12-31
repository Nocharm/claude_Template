---
paths:
  - "**/.env.example"
  - "**/{settings,config}.{py,ts,js}"
  - "**/{docker-compose,compose}*.{yml,yaml}"
---

# 새 설정 값을 둘 자리

| 갈래 | 자리 |
|---|---|
| 배포마다 다름 | `.env.example` + 설정 코드 + compose `environment:` |
| 코드 없이 조정할 값 | `.env.example` + 설정 코드(서버에서도 바꾸려면 compose까지) |
| 업무 상수(바꾸면 핵심 규칙이 바뀐다) | 설정 코드의 기본값만, env로 내보이지 않는다 |

- compose에 `env_file`이 없으면 `environment:`에 적지 않은 값은 서버에서만 조용히 기본값이 된다.
- 같은 값을 모듈 상수와 설정 코드에 함께 두지 않는다.
