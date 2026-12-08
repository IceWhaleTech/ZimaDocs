#!/bin/sh
# ZimaBlade SATA hot-plug fix — one-click installer
# Usage: sudo sh sata-lpm-fix-install.sh
# Run once; this file can be deleted afterwards (the fix stays installed).
#
# What it does:
#   1) Create /etc/systemd/system/sata-lpm-fix.sh (disable LPM + wake the PHY)
#   2) Create /etc/systemd/system/sata-lpm-fix.service (run at boot)
#   3) Enable and run once immediately

set -u

FIX_SCRIPT="/etc/systemd/system/sata-lpm-fix.sh"
SERVICE="/etc/systemd/system/sata-lpm-fix.service"

if [ "$(id -u)" -ne 0 ]; then
    echo "Please run as root: sudo sh $0" >&2
    exit 1
fi

# 0) Clean up any previous install (avoid stale-path conflicts)
systemctl disable sata-lpm-fix.service 2>/dev/null
rm -f /etc/systemd/system/sata-lpm-fix.service /etc/systemd/system/sata-lpm-fix.sh /usr/local/bin/sata-lpm-fix.sh

# 1) Write the fix script (runs once at boot: disable LPM, then rescan to wake the PHY)
cat > "$FIX_SCRIPT" <<'FIXEOF'
#!/bin/sh
set -u

HOSTS=/sys/class/scsi_host/host*
POLICY=max_performance
SETTLE=1
MAX_WAIT=30

i=0
while [ "$i" -lt "$MAX_WAIT" ]; do
    found=0
    for h in $HOSTS; do
        [ -d "$h" ] && found=1 && break
    done
    [ "$found" -eq 1 ] && break
    sleep 1
    i=$((i + 1))
done

for h in $HOSTS; do
    [ -d "$h" ] || continue
    if [ -w "$h/link_power_management_policy" ]; then
        echo "$POLICY" > "$h/link_power_management_policy" 2>/dev/null
    fi
done

sleep "$SETTLE"

for h in $HOSTS; do
    [ -d "$h" ] || continue
    if [ -w "$h/scan" ]; then
        echo "- - -" > "$h/scan" 2>/dev/null
    fi
done

exit 0
FIXEOF
chmod +x "$FIX_SCRIPT"

# 2) Write the systemd service unit
cat > "$SERVICE" <<'SERVEOF'
[Unit]
Description=Disable SATA LPM and kick PHY awake (ZimaBlade hot-plug fix)
After=local-fs.target

[Service]
Type=oneshot
ExecStart=/etc/systemd/system/sata-lpm-fix.sh
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
SERVEOF

# 3) Enable and run once immediately
systemctl daemon-reload
systemctl enable --now sata-lpm-fix.service

# 4) Verify output
echo ""
echo "=== Installation complete ==="
echo "Fix script: $FIX_SCRIPT"
echo "Service unit: $SERVICE"
echo ""
echo "Current LPM policy per port (should be max_performance):"
cat /sys/class/scsi_host/host*/link_power_management_policy 2>/dev/null
echo ""
echo "Service status:"
systemctl is-enabled sata-lpm-fix.service 2>/dev/null
systemctl is-active sata-lpm-fix.service 2>/dev/null
