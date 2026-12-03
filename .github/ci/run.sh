#!/usr/bin/env bash
set -euo pipefail
source .github/ci/setup.sh

case "${1:-}" in
  test)
    bazelisk test //...
    ;;
  example)
    cd examples/basic
    bazelisk build //styles
    bazelisk run //:gazelle -- update -mode=diff
    ;;
  integration)
    cd integration/gazelle_ts
    bb_platform=(
      --extra_execution_platforms=//:buildbuddy_linux_x86_64_gnu
      --platforms=//:buildbuddy_linux_x86_64_gnu
    )
    bazelisk test "${bb_platform[@]}" //...
    bazelisk build "${bb_platform[@]}" //live:live
    bazelisk run "${bb_platform[@]}" //:gazelle -- update -mode=diff
    ;;
  *) echo 'Unknown CI suite' >&2; exit 1 ;;
esac
