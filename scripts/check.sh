#!/bin/sh

set -u

PASSED=0
FAILED=0

check() {
    NAME="$1"
    shift

    printf '%-24s' "$NAME"

    if "$@"; then
        echo "PASS"
        PASSED=$((PASSED + 1))
    else
        echo "FAIL"
        FAILED=$((FAILED + 1))
    fi
}

check "Shell syntax" sh -n install.sh scripts/git_backup.sh
check "ShellCheck" shellcheck --severity=error install.sh scripts/git_backup.sh
check "YAML lint" yamllint .github/dependabot.yml .github/workflows/shellcheck.yml
check "Git diff" git diff --check

echo
echo "RESULT: $PASSED passed, $FAILED failed"

if [ "$FAILED" -eq 0 ]; then
    echo "All local checks passed."
    exit 0
else
    echo "Some checks failed."
    exit 1
fi
