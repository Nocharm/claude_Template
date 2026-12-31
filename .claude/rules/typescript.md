---
paths:
  - "**/*.{ts,tsx,js,jsx,mjs}"
---

# TypeScript · React

- `strict`를 켜고 `any`를 쓰지 않는다. `@ts-ignore` · `eslint-disable`로 가리지 않고 원인을 고친다.
- named export만(프레임워크가 요구하는 페이지 · 설정 파일 제외). 객체 꼴은 `interface`.
- 이벤트는 부르는 쪽 `handle…`, prop은 `on…`.
- 파생 상태는 `useEffect`가 아니라 렌더 중에 계산한다.
- HTTPS나 localhost가 아닌 주소로 배포하면 `crypto.randomUUID` · `crypto.subtle` · Clipboard API가 없다. 폴백을 두고 localhost가 아닌 주소로 확인한다.
