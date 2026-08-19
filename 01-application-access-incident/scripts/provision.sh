#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get update -qq
apt-get install -y -qq sudo

hostnamectl set-hostname app01

if ! getent group appsvc >/dev/null; then
    groupadd --system appsvc
fi

if ! id appsvc >/dev/null 2>&1; then
    useradd --system --gid appsvc --home-dir /opt/internalapp --shell /usr/sbin/nologin appsvc
fi

install -d -o root -g appsvc -m 0750 /opt/internalapp
install -d -o root -g appsvc -m 0750 /opt/internalapp/bin
install -d -o root -g appsvc -m 0750 /opt/internalapp/config
install -d -o root -g appsvc -m 0750 /opt/internalapp/data

cat > /opt/internalapp/config/app.conf <<'EOF'
application_name=acme-internal-portal
log_level=normal
region=internal-west
EOF

cat > /opt/internalapp/config/runtime.conf <<'EOF'
request_timeout_seconds=15
healthcheck_name=configuration-readiness
EOF

cat > /opt/internalapp/data/README <<'EOF'
Application runtime data is maintained by Acme Internal Systems automation.
EOF

cat > /opt/internalapp/bin/internalapp-check <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

if [[ "${1:-}" != "status" ]]; then
    printf 'Usage: internalapp status\n' >&2
    exit 2
fi

config_file=/opt/internalapp/config/runtime.conf

if ! config_contents=$(cat "$config_file" 2>/dev/null); then
    printf 'ERROR: Unable to load application configuration.\n' >&2
    exit 1
fi

if [[ -z "$config_contents" ]]; then
    printf 'ERROR: Application configuration is empty.\n' >&2
    exit 1
fi

printf 'Acme Internal Systems application status: healthy\n'
printf 'Configuration resource: loaded\n'
EOF

cat > /usr/local/bin/internalapp <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

if [[ "${1:-}" != "status" ]]; then
    printf 'Usage: internalapp status\n' >&2
    exit 2
fi

exec sudo -u appsvc -- /opt/internalapp/bin/internalapp-check status
EOF

chown root:appsvc /opt/internalapp/config/app.conf /opt/internalapp/config/runtime.conf
chmod 0640 /opt/internalapp/config/app.conf /opt/internalapp/config/runtime.conf
chown root:appsvc /opt/internalapp/data/README
chmod 0640 /opt/internalapp/data/README
chmod 0750 /opt/internalapp/bin/internalapp-check
chown root:root /usr/local/bin/internalapp
chmod 0755 /usr/local/bin/internalapp

# The environment is assembled in a working state before the incident state is applied.
chown root:root /opt/internalapp/config/runtime.conf

install -d -o vagrant -g vagrant -m 0755 /vagrant/evidence
chmod 0755 /vagrant/validation/validate.sh

printf 'Provisioning complete.\n'
