[🇮🇩 Bahasa Indonesia](README.md) | 🇬🇧 English

# Network Observability Lab: Zabbix, SNMP, Syslog, NetFlow

A network administration lab that monitors a MikroTik router and Debian servers in VirtualBox. Metrics are collected over SNMP, logs are centralized with rsyslog, and traffic flows are analyzed with nfdump.

## Topology

![Network topology](docs/topology/topology.jpg)

Editable source: [topology.drawio](docs/topology/topology.drawio)

| VM | Role | IP (VLAN 10) |
|---|---|---|
| MikrotikRouterOS | Router-Core, SNMPv2c, syslog, Traffic Flow | 192.168.10.1 |
| DebianServer | Zabbix 7.0.33, MariaDB, rsyslog, nfcapd | 192.168.10.10 |
| client-linux | app-server, SNMPv3 authPriv (SHA + AES) | 192.168.10.20 |
| DebianOS | NOC workstation | 192.168.10.50 |

## Structure

```text
configs/   per-device configuration samples
scripts/   SNMP verification
docs/      topology and test evidence
```

## Usage

Copy `.env.example` to `.env`, fill in the values, then run on nms-server:

```bash
set -a; . ./.env; set +a
bash scripts/verify-snmp.sh
```

## Results

- app-server CPU reached 100% under stress and raised a Zabbix problem.
- nfdump recorded 229 flows (21.5 MB). The top source was `162.159.140.220` (97.3%).
- The top destination appears as `10.0.4.15`, the router NAT address, not the client IP.

## Limitations

- VM clocks were not synchronized, so timestamps differ between screenshots.
- `snmpset`, MIB browser, and Wireshark were not tested.
- This setup is for lab use. SHA-1 and SNMPv2c are not recommended for production.

## Evidence Gallery

### Lab Setup

**MikrotikRouterOS adapters**

![MikrotikRouterOS adapters](docs/evidence/00-vm-router.png)

**DebianServer adapters**

![DebianServer adapters](docs/evidence/00-vm-nms.png)

**client-linux adapters**

![client-linux adapters](docs/evidence/00-vm-app.png)

**DebianOS adapters**

![DebianOS adapters](docs/evidence/00-vm-noc.png)

### SNMP v2c and v3

**SNMP enabled on Router-Core**

![SNMP enabled on Router-Core](docs/evidence/11-router-snmp.png)

**snmpd running on UDP 161**

![snmpd running on UDP 161](docs/evidence/12-snmpd-service.png)

**sysDescr, sysUpTime, sysName**

![sysDescr, sysUpTime, sysName](docs/evidence/13-snmp-system-oid.png)

**Router-Core ifInOctets**

![Router-Core ifInOctets](docs/evidence/14-router-ifinoctets.png)

**app-server ifInOctets**

![app-server ifInOctets](docs/evidence/15-app-ifinoctets.png)

**SNMPv3 authPriv snmpget**

![SNMPv3 authPriv snmpget](docs/evidence/16-snmpv3-get.png)

### Centralized Syslog

**rsyslog config and port 514**

![rsyslog config and port 514](docs/evidence/21-rsyslog-config.png)

**RouterOS logging rules**

![RouterOS logging rules](docs/evidence/22-router-logging.png)

**Per-host log directories**

![Per-host log directories](docs/evidence/23-log-tree.png)

**Log from app-server**

![Log from app-server](docs/evidence/24-log-app.png)

**Log from Router-Core**

![Log from Router-Core](docs/evidence/25-log-router.png)

### Zabbix NMS

**Zabbix services running**

![Zabbix services running](docs/evidence/31-services.png)

**NOC joined to VLAN 10**

![NOC joined to VLAN 10](docs/evidence/32-noc-vlan10.png)

**Monitored hosts**

![Monitored hosts](docs/evidence/33-hosts.png)

**480 s CPU stress test**

![480 s CPU stress test](docs/evidence/34-stress.png)

**CPU spike to 100%**

![CPU spike to 100%](docs/evidence/35-cpu-spike.png)

**High CPU utilization problem**

![High CPU utilization problem](docs/evidence/36-problem.png)

**Memory utilization**

![Memory utilization](docs/evidence/37-memory.png)

**vlan10-corp bits received**

![vlan10-corp bits received](docs/evidence/38-bandwidth.png)

**vlan10-corp in/out bandwidth**

![vlan10-corp in/out bandwidth](docs/evidence/39-bandwidth-inout.png)

### Traffic Flow (NetFlow v9)

**Traffic Flow configuration**

![Traffic Flow configuration](docs/evidence/41-traffic-flow.png)

**nfcapd on UDP 2055**

![nfcapd on UDP 2055](docs/evidence/42-nfcapd.png)

**Test traffic**

![Test traffic](docs/evidence/43-test-traffic.png)

**Top 3 sources**

![Top 3 sources](docs/evidence/44-top-src.png)

**Top 3 destinations**

![Top 3 destinations](docs/evidence/45-top-dst.png)
