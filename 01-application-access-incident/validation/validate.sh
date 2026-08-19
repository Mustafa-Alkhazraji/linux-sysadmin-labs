#!/usr/bin/env bash
set -uo pipefail

pass_count=0
fail_count=0
warn_count=0

pass_check() {
    printf '[PASS] %s\n' "$1"
    pass_count=$((pass_count + 1))
}

fail_check() {
    printf '[FAIL] %s\n' "$1"
    fail_count=$((fail_count + 1))
}

warn_check() {
    printf '[WARN] %s\n' "$1"
    warn_count=$((warn_count + 1))
}

if [[ "$(hostname)" == "app01" ]]; then
    pass_check 'Host is named app01.'
else
    fail_check 'Host is not named app01.'
fi

if id appsvc >/dev/null 2>&1; then
    pass_check 'Expected application identity appsvc exists.'
else
    fail_check 'Expected application identity appsvc is missing.'
fi

for resource in /opt/internalapp/bin/internalapp-check /opt/internalapp/config/app.conf /opt/internalapp/config/runtime.conf /opt/internalapp/data/README; do
    if [[ -e "$resource" ]]; then
        pass_check "Required resource exists: $resource"
    else
        fail_check "Required resource is missing: $resource"
    fi
done

if [[ -r /opt/internalapp/config/runtime.conf ]] && sudo -u appsvc -- test -r /opt/internalapp/config/runtime.conf; then
    pass_check 'Application identity can read its required configuration resource.'
else
    fail_check 'Application identity cannot read its required configuration resource.'
fi

if sudo -u appsvc -- /opt/internalapp/bin/internalapp-check status >/tmp/internalapp-validation.out 2>/tmp/internalapp-validation.err; then
    pass_check 'Application status test succeeds as appsvc.'
else
    fail_check 'Application status test does not succeed as appsvc.'
fi

if [[ -d /opt/internalapp/config && ! -w /opt/internalapp/config ]]; then
    pass_check 'Configuration directory is not writable by everyone.'
else
    fail_check 'Configuration directory is writable by everyone.'
fi

if find /opt/internalapp -xdev \( -type f -o -type d \) -perm -0002 -print -quit | grep -q .; then
    fail_check 'One or more application resources are world-writable.'
else
    pass_check 'Application resources are not world-writable.'
fi

config_mode=$(stat -c '%a' /opt/internalapp/config/runtime.conf 2>/dev/null || printf 'unknown')
if [[ "$config_mode" != "777" && "$config_mode" != "666" && "$config_mode" != "world-writable" ]]; then
    pass_check 'Required configuration does not use an excessively broad mode.'
else
    fail_check 'Required configuration uses an excessively broad mode.'
fi

if [[ -s /tmp/internalapp-validation.err ]]; then
    warn_check 'The application emitted diagnostic text during validation.'
fi

printf '\nChecks passed: %d, failed: %d, warnings: %d\n' "$pass_count" "$fail_count" "$warn_count"
if (( fail_count == 0 )); then
    printf 'LAB STATUS: PASSED\n'
    exit 0
fi

printf 'LAB STATUS: FAILED\n'
exit 1
