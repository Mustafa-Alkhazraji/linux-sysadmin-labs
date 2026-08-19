#!/usr/bin/env bash
set -u

failures=0
warnings=0

pass() { printf 'PASS: %s\n' "$1"; }
fail() { printf 'FAIL: %s\n' "$1"; failures=$((failures + 1)); }
warning() { printf 'WARNING: %s\n' "$1"; warnings=$((warnings + 1)); }

check_id() {
    local name=$1
    if id "$name" >/dev/null 2>&1; then pass "user $name exists"; else fail "user $name exists"; fi
}

check_id appsvc
check_id jordan

if getent group appdev >/dev/null; then pass "group appdev exists"; else fail "group appdev exists"; fi

if id -nG jordan 2>/dev/null | tr ' ' '\n' | grep -qx appdev; then
    pass "jordan is a member of appdev"
else
    fail "jordan is a member of appdev"
fi

if id -nG appsvc 2>/dev/null | tr ' ' '\n' | grep -qx appdev; then
    pass "appsvc is a member of appdev"
else
    fail "appsvc is a member of appdev"
fi

check_path() {
    local path=$1
    local expected_owner=$2
    local expected_group=$3
    local expected_mode=$4
    local actual_owner actual_group actual_mode

    if [[ ! -e "$path" ]]; then
        fail "$path exists"
        return
    fi
    pass "$path exists"
    actual_owner=$(stat -c '%U' "$path")
    actual_group=$(stat -c '%G' "$path")
    actual_mode=$(stat -c '%a' "$path")
    [[ "$actual_owner" == "$expected_owner" ]] && pass "$path owner is $expected_owner" || fail "$path owner is $expected_owner"
    [[ "$actual_group" == "$expected_group" ]] && pass "$path group is $expected_group" || fail "$path group is $expected_group"
    [[ "$actual_mode" == "$expected_mode" ]] && pass "$path mode is $expected_mode" || fail "$path mode is $expected_mode"
}

check_path /opt/internalapp root appdev 2770
check_path /opt/internalapp/bin root appdev 2770
check_path /opt/internalapp/config root appdev 2770
check_path /opt/internalapp/logs root appdev 2770
check_path /opt/internalapp/README.txt root appdev 660
check_path /opt/internalapp/config/application.conf appsvc appdev 660
check_path /opt/internalapp/bin/healthcheck.sh appsvc appdev 750
check_path /opt/internalapp/logs/application.log appsvc appdev 660

if runuser --user jordan -- test -r /opt/internalapp/config/application.conf; then
    pass "jordan can read the application configuration"
else
    fail "jordan can read the application configuration"
fi

if runuser --user appsvc -- test -r /opt/internalapp/config/application.conf; then
    pass "appsvc can read the application configuration"
else
    fail "appsvc can read the application configuration"
fi

if runuser --user jordan -- test -w /opt/internalapp/config; then
    pass "jordan can write to the shared configuration directory"
else
    fail "jordan can write to the shared configuration directory"
fi

test_file=/opt/internalapp/config/.lab-validation-$$
if runuser --user jordan -- touch "$test_file" 2>/dev/null && rm -f "$test_file"; then
    pass "jordan can create a file in the shared configuration directory"
else
    fail "jordan can create a file in the shared configuration directory"
    rm -f "$test_file"
fi

if [[ -f /opt/lab/evidence/stage1_report.txt ]]; then
    pass "student evidence report exists"
else
    warning "student evidence report is missing"
fi

if (( failures == 0 )); then
    printf 'LAB STATUS: PASSED\n'
    exit 0
else
    printf 'LAB STATUS: FAILED\n'
    exit 1
fi
