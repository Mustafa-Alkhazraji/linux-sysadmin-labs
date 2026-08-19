#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive
apt-get update

hostnamectl set-hostname app01

groupadd --force appdev

if ! id appsvc >/dev/null 2>&1; then
    useradd --system --home-dir /nonexistent --shell /usr/sbin/nologin appsvc
fi
usermod --append --groups appdev appsvc

if ! id jordan >/dev/null 2>&1; then
    useradd --create-home --shell /bin/bash jordan
fi
usermod --append --groups appdev jordan

install --directory --owner=root --group=appdev --mode=2770 /opt/internalapp
install --directory --owner=root --group=appdev --mode=2770 /opt/internalapp/bin
install --directory --owner=root --group=appdev --mode=2770 /opt/internalapp/config
install --directory --owner=root --group=appdev --mode=2770 /opt/internalapp/logs

cat > /opt/internalapp/README.txt <<'EOF'
Acme Internal Systems application resources.
Use the application team account for normal shared work.
EOF
cat > /opt/internalapp/config/application.conf <<'EOF'
application_name=internal-app
listen_address=127.0.0.1
log_directory=/opt/internalapp/logs
EOF
cat > /opt/internalapp/bin/healthcheck.sh <<'EOF'
#!/usr/bin/env bash
printf '%s\n' "internal-app: healthy"
EOF
cat > /opt/internalapp/logs/application.log <<'EOF'
2026-01-15T09:00:00Z application started
2026-01-15T09:04:12Z configuration loaded
EOF

chown root:appdev /opt/internalapp/README.txt
chmod 0660 /opt/internalapp/README.txt
chown appsvc:appdev /opt/internalapp/config/application.conf
chmod 0660 /opt/internalapp/config/application.conf
chown appsvc:appdev /opt/internalapp/bin/healthcheck.sh
chmod 0750 /opt/internalapp/bin/healthcheck.sh
chown appsvc:appdev /opt/internalapp/logs/application.log
chmod 0660 /opt/internalapp/logs/application.log

chown root:appsvc /opt/internalapp/config

install --directory --owner=root --group=root --mode=0755 /opt/lab
install --directory --owner=vagrant --group=vagrant --mode=0775 /opt/lab/evidence
install --owner=root --group=root --mode=0755 /vagrant/scripts/validate.sh /opt/lab/validate.sh
