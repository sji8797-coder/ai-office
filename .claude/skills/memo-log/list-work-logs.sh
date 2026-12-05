#!/usr/bin/env bash
# 저장소에 있는 작업 기록 파일을 모두 찾아 한 줄에 하나씩 출력한다.
#   <id><TAB><위치><TAB><파일 경로>
# 위치는 WORKTREE(지금 작업 폴더) 또는 원격 브랜치 이름(origin/...)이다.
# 아직 main에 합쳐지지 않은 브랜치의 기록도 찾으려고 원격 브랜치를 모두 본다.
# 같은 id는 처음 찾은 것 하나만 낸다. id 형식이 맞지 않는 파일은 건너뛴다.
set -u

cd "$(git rev-parse --show-toplevel)" || exit 1

if ! git fetch --quiet origin 2>/dev/null; then
  echo "원격 브랜치를 새로 가져오지 못했습니다. 이미 받아 둔 것만 봅니다." >&2
fi

read_id() {
  sed -n 's/^id:[[:space:]]*\(log-[0-9]\{8\}-[a-z0-9]\{6\}\)[[:space:]]*$/\1/p' | head -n 1
}

{
  for path in work-log/*.md; do
    [ -f "$path" ] || continue
    id=$(read_id < "$path")
    [ -n "$id" ] && printf '%s\tWORKTREE\t%s\n' "$id" "$path"
  done

  git for-each-ref --format='%(refname)' refs/remotes/origin | while read -r ref; do
    [ "$ref" = "refs/remotes/origin/HEAD" ] && continue
    name=${ref#refs/remotes/}
    git ls-tree -r --name-only "$ref" -- work-log/ 2>/dev/null | grep '\.md$' | while read -r path; do
      id=$(git show "$ref:$path" 2>/dev/null | read_id)
      [ -n "$id" ] && printf '%s\t%s\t%s\n' "$id" "$name" "$path"
    done
  done
} | awk -F'\t' '!seen[$1]++'
