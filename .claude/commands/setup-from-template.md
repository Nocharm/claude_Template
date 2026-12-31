---
description: claude-code-template을 복사해 시작한 프로젝트의 첫 설정을 마친다(CLAUDE.md · README 채우기, 템플릿 문서 정리)
disable-model-invocation: true
---
복사한 템플릿을 이 프로젝트의 것으로 바꾼다. 추가 설명: $ARGUMENTS

`docs/template/`이 없으면 이미 끝난 프로젝트다. 그렇게 알리고 멈춘다. 템플릿 저장소 자체(`git remote -v`가 `claude-code-template`)에서도 멈춘다.

1. **알아내기** - 의존성 파일 · 소스 · 기존 문서를 읽는다. 코드가 아직 없고 추가 설명도 없으면 무엇을 만들지, 누가 쓰는지, 스택을 한 번에 묻는다.
2. **`CLAUDE.md`** - `_TODO_`를 채운다. 명령은 돌려 본 것만 적고, 돌려 보지 못한 것은 보고한다. 적을 것이 없는 절은 지운다. 코드에서 바로 알 수 있는 것은 적지 않는다.
3. **`README.md`** - 무엇 · 누가 · 설치 · 주요 명령 · 폴더로 바꾼다.
4. **지울 것** - 아래를 목록으로 보이고 한 번에 확인받아 지운다.
   - `docs/template/`
   - `PROGRESS.md`의 템플릿 기록(제목과 첫 설명만 남긴다)
   - 템플릿에서 따라온 `.claude/settings.local.json`(개인 권한 설정)
   - 쓰지 않을 `.claude/rules/` 파일. `paths`가 맞지 않으면 실리지 않으니 남겨 둬도 된다
5. **맞추기** - 남긴 규칙의 `paths`가 이 프로젝트의 파일에 걸리는지, `test-ids.md`의 꼴이 기존 코드와 맞는지 본다. `.claude/hooks/lint-edited.sh`가 쓰는 eslint · ruff가 설치돼 있는지도 본다.

끝나면 바꾼 것, 지운 것, 남은 `_TODO_`를 보고한다. 커밋하지 않는다.
