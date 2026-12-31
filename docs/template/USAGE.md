# 사용 가이드

## 시작하기

```bash
# 1) 복사 - 추적 중인 파일만 옮긴다(git 이력과 개인 설정 settings.local.json은 빠진다)
mkdir -p ~/new-project
git -C /path/to/claude-code-template archive HEAD | tar -x -C ~/new-project
cd ~/new-project && git init

# 2) Claude Code 안에서
/setup-from-template 사내 재고 관리 웹 서비스, FastAPI + Next.js
```

`/setup-from-template`이 `CLAUDE.md`와 `README.md`를 채우고 `docs/template/`을 지운다. 설명을 붙이지 않으면 코드를 읽고, 코드도 없으면 묻는다. `/init`은 따로 부르지 않아도 된다.

이미 있는 프로젝트에는 `.claude/`만 옮긴다. 그 프로젝트에 `.claude/settings.json`이 있으면 덮지 말고 합친다.

## 프로젝트 규칙 더하기

| 무엇 | 어디에 |
|---|---|
| 모든 작업에 필요한 사실 · 제약 | `CLAUDE.md`(200줄 이내) |
| 특정 파일을 다룰 때만 필요한 규칙 | `.claude/rules/<주제>.md` + `paths` |
| 여러 단계의 절차(릴리스 등) | `.claude/commands/<이름>.md` |
| 반드시 지켜야 하는 것 | lint · 시험 · hook · 권한 설정(`/harden`) |
| 길게 설명할 시행착오 | `docs/lessons/`, `CLAUDE.md`에는 언제 읽을지 한 줄 |

```markdown
---
paths:
  - "src/api/**/*.ts"
---
```

`paths`가 없으면 매 세션 실린다.

## FAQ

**규칙이 실렸는지 어떻게 보나?** `/context`로 지금 실린 것을 본다. `paths` 규칙은 맞는 파일을 읽은 뒤에 나타난다.

**superpowers 같은 플러그인과 부딪히면?** `working-style.md`가 먼저라고 적어 두었다. 그래도 절차가 무거우면 `.claude/settings.json`에 `"enabledPlugins": {"superpowers@claude-plugins-official": false}`를 넣어 그 프로젝트에서만 끈다.

**`/agile`은 어디 갔나?** 작은 수정을 바로 처리하는 것이 기본이 되어 없앴다.

**`/sync-all`은?** `/sync all`로 합쳤다.
