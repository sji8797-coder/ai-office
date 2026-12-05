---
id: log-20261206-k5k7yr
title: 2026. 12. 6. Codex와 작업 기록을 함께 쓰도록 설정
created: 2026-12-06T02:42+09:00
tool: claude
branch: claude/blissful-cerf-d5iewo
---

## 요청한 것

- Claude의 작업 기록 스킬을 Codex에서도 함께 쓸 수 있게 하기
- 오래 쓰기 좋은 방식으로, 저장소 파일을 기록의 원본으로 두기

## 한 일

- **.agents/skills/work-log/SKILL.md**: Codex가 읽는 스킬. 작업 기록을 `work-log/` 폴더에 정해진 형식의 파일로 남긴다
- **AGENTS.md**: Codex가 작업을 마치면 위 스킬을 따르도록 하는 규칙
- **.claude/skills/memo-log/SKILL.md**: Claude도 파일을 먼저 쓰고 메모장에 옮기도록 고침. 다른 도구가 남긴 파일 중 메모장에 없는 것을 옮기는 단계 추가
- **.claude/skills/memo-log/list-work-logs.sh**: 작업 폴더와 원격 브랜치에서 기록 파일을 모두 찾는 스크립트
- **CLAUDE.md**: 바뀐 흐름에 맞게 규칙 수정

## 결과와 확인한 것

- 스크립트를 실행해 이 기록 파일을 찾아내는 것을 확인함
- 이 기록을 새 순서대로 메모장에 써서 들어간 것을 확인함
- Codex가 스킬을 실제로 읽는지는 이 환경에 Codex가 없어 확인하지 못함
- [PR #2](https://github.com/sji8797-coder/ai-office/pull/2)를 만들어 main에 합칠 준비를 함

## 남은 일

- [ ] PR #2를 main에 합치기 (합쳐야 Codex가 새 규칙을 읽는다)
- [ ] Codex에서 작업을 하나 해 보고 `work-log/`에 파일이 생기는지 확인
