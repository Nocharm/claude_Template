---
paths:
  - "**/*.{tsx,jsx,vue,svelte}"
---

# data-testid

- 사람이 조작하거나 상태가 바뀌는 요소(버튼 · 입력 · 모달 · 탭 · 로딩/오류/빈 상태 · 목록과 그 항목)에 붙인다. 레이아웃과 장식에는 붙이지 않는다.
- 꼴은 `ComponentName-role`(`LoginForm-emailInput`), 목록 항목은 키를 덧붙인다(`TodoList-item-${todo.id}`). 이미 다른 꼴을 쓰는 프로젝트는 그 꼴을 따른다. 한 화면에 같은 값이 둘이면 안 된다.
- 식별에만 쓴다. 스타일이나 동작을 이것으로 가르지 않는다.
