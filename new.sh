#!/usr/bin/env bash
# usage: ./new.sh 1 two-sum
set -euo pipefail
cd "$(dirname "$0")"
[[ $# -eq 2 ]] || {
  echo "usage: $0 <number> <slug>" >&2
  exit 1
}

dir=$(printf 'problems/p%04d_%s' "$((10#$1))" "${2//-/_}")
[[ -e $dir ]] && {
  echo "$dir exists" >&2
  exit 1
}
mkdir -p "$dir"
touch "$dir/__init__.py"
printf 'class Solution:\n    pass\n' >"$dir/solution.py"
printf 'from .solution import Solution\n\n\ndef test_example_1():\n    s = Solution()\n' >"$dir/test_solution.py"
echo "created $dir"
