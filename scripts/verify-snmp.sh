#!/usr/bin/env bash
# Jalankan di nms-server: set -a; . ./.env; set +a; bash scripts/verify-snmp.sh
set -euo pipefail
: "${SNMP_COMMUNITY:?}" "${SNMP_USER:?}" "${SNMP_AUTH_PASS:?}" "${SNMP_PRIV_PASS:?}"
SYSTEM_OIDS=(.1.3.6.1.2.1.1.1.0 .1.3.6.1.2.1.1.3.0 .1.3.6.1.2.1.1.5.0)

snmpget -v2c -c "$SNMP_COMMUNITY" -On 192.168.10.1 "${SYSTEM_OIDS[@]}"
snmpget -v3 -l authPriv -u "$SNMP_USER" -a SHA -A "$SNMP_AUTH_PASS" \
  -x AES -X "$SNMP_PRIV_PASS" -On 192.168.10.20 "${SYSTEM_OIDS[@]}"
