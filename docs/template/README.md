# Claude Code Template

Claude Code 프로젝트의 공통 규칙 · 커맨드 · hook을 담은 템플릿. bpm과 sop-archivist에서 실제로 쓰며 남은 것만 추렸고, Opus 5.6을 기준으로 맞췄다.

시작은 두 단계다. 복사하고 `/setup-from-template`을 부른다. 자세한 것은 [`USAGE.md`](./USAGE.md).

## 구성

| 파일 | 역할 | 실리는 때 |
|---|---|---|
| `CLAUDE.md` | 프로젝트 · 명령 · 제약의 빈 틀 | 늘 |
| `.claude/rules/working-style.md` | 일하는 법(최우선) | 늘 |
| `.claude/rules/git.md` | 커밋 · PROGRESS · 머지 | 늘 |
| `.claude/rules/python.md` · `typescript.md` | 언어 규칙 | 해당 언어 파일을 다룰 때 |
| `.claude/rules/test-ids.md` | `data-testid` | UI 컴포넌트를 다룰 때 |
| `.claude/rules/config.md` · `docker.md` | 설정 값 · Docker | 설정 · Docker 파일을 다룰 때 |
| `.claude/commands/setup-from-template.md` | 첫 설정 | 부를 때 |
| `.claude/commands/sync.md` | 코드와 어긋난 설정 · 문서 맞추기(`/sync` · `/sync all`) | 부를 때 |
| `.claude/commands/harden.md` | 되풀이된 교정을 검사로 바꾸기 | 부를 때 |
| `.claude/hooks/lint-edited.sh` | 편집 직후 그 파일만 eslint · ruff | 편집마다 |
| `.claude/settings.json` | hook 등록, 강제 푸시 전 확인 | 늘 |

## 원칙

- **모델이 기본으로 하는 것은 적지 않는다.** 코드만 봐서는 모르는 것과 우리가 다르게 정한 것만 남긴다.
- **필요할 때만 싣는다.** `@import`는 나눠도 처음에 다 실린다. `.claude/rules/`의 `paths`는 해당 파일을 다룰 때만 실린다.
- **문장보다 검사.** 같은 교정이 두 번째면 `/harden`으로 lint나 시험을 만든다.
