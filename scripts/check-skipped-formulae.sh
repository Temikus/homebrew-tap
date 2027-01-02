#!/usr/bin/env bash
# Fail if `brew test-bot --only-formulae` skipped a formula this runner supports.
# Usage: scripts/check-skipped-formulae.sh (from the directory test-bot ran in)
#
# test-bot exits 0 when an unbottled formula fails to install or test, and lists
# it in skipped_or_failed_formulae-<bottle tag>.txt as comma-separated names.

set -euo pipefail

shopt -s nullglob
reports=(skipped_or_failed_formulae-*.txt)
if [[ "${#reports[@]}" -ne 1 ]]
then
  echo "::error::Expected one skipped_or_failed_formulae-*.txt, found ${#reports[@]}"
  exit 1
fi

IFS=, read -ra skipped <<<"$(<"${reports[0]}")"

status=0
for formula in ${skipped[@]+"${skipped[@]}"}
do
  # test-bot also lists formulae whose `depends_on arch:` or `macos:` rules out this runner.
  # shellcheck disable=SC2016
  supported="$(brew ruby -e 'puts Formulary.factory(ARGV.fetch(0)).requirements.all?(&:satisfied?)' -- "${formula}")"
  if [[ "${supported}" == "false" ]]
  then
    echo "${formula}: not supported on this runner"
  else
    echo "::error::${formula}: failed or skipped by test-bot, see the previous step"
    status=1
  fi
done
exit "${status}"
