🇮🇩 Bahasa Indonesia | [🇬🇧 English](README.en.md)

# Network Observability Lab: Zabbix, SNMP, Syslog, NetFlow

Lab praktikum Administrasi Jaringan Komputer untuk memantau router MikroTik dan server Debian di VirtualBox. Metrik diambil lewat SNMP, log dikumpulkan dengan rsyslog, dan arus trafik dianalisis dengan nfdump.

## Topologi

![Topologi jaringan](docs/topology/topology.jpg)

File yang bisa diedit: [topology.drawio](docs/topology/topology.drawio)

| VM | Peran | IP (VLAN 10) |
|---|---|---|
| MikrotikRouterOS | Router-Core, SNMPv2c, syslog, Traffic Flow | 192.168.10.1 |
| DebianServer | Zabbix 7.0.33, MariaDB, rsyslog, nfcapd | 192.168.10.10 |
| client-linux | app-server, SNMPv3 authPriv (SHA + AES) | 192.168.10.20 |
| DebianOS | NOC workstation | 192.168.10.50 |

## Struktur

```text
configs/   contoh konfigurasi per perangkat
scripts/   verifikasi SNMP
docs/      topologi dan bukti pengujian
```

## Cara Pakai

Salin `.env.example` menjadi `.env`, isi nilainya, lalu jalankan di nms-server:

```bash
set -a; . ./.env; set +a
bash scripts/verify-snmp.sh
```

## Hasil

- CPU app-server mencapai 100% saat uji stress dan memicu problem di Zabbix.
- nfdump mencatat 229 flow (21,5 MB). Sumber terbesar `162.159.140.220` (97,3%).
- Tujuan terbesar tercatat sebagai `10.0.4.15`, yaitu alamat NAT router, bukan IP klien.

## Keterbatasan

- Jam antar VM tidak sinkron, sehingga timestamp antar screenshot bisa berbeda.
- `snmpset`, MIB browser, dan Wireshark belum diuji.
- Konfigurasi ini untuk lab. SHA-1 dan SNMPv2c tidak disarankan untuk produksi.

## Galeri Bukti

### Persiapan Lab

**Adapter MikrotikRouterOS**

![Adapter MikrotikRouterOS](docs/evidence/00-vm-router.png)

**Adapter DebianServer**

![Adapter DebianServer](docs/evidence/00-vm-nms.png)

**Adapter client-linux**

![Adapter client-linux](docs/evidence/00-vm-app.png)

**Adapter DebianOS**

![Adapter DebianOS](docs/evidence/00-vm-noc.png)

### SNMP v2c dan v3

**SNMP aktif di Router-Core**

![SNMP aktif di Router-Core](docs/evidence/11-router-snmp.png)

**snmpd aktif di UDP 161**

![snmpd aktif di UDP 161](docs/evidence/12-snmpd-service.png)

**sysDescr, sysUpTime, sysName**

![sysDescr, sysUpTime, sysName](docs/evidence/13-snmp-system-oid.png)

**ifInOctets Router-Core**

![ifInOctets Router-Core](docs/evidence/14-router-ifinoctets.png)

**ifInOctets app-server**

![ifInOctets app-server](docs/evidence/15-app-ifinoctets.png)

**snmpget v3 authPriv**

![snmpget v3 authPriv](docs/evidence/16-snmpv3-get.png)

### Syslog Terpusat

**Konfigurasi rsyslog dan port 514**

![Konfigurasi rsyslog dan port 514](docs/evidence/21-rsyslog-config.png)

**Aturan logging RouterOS**

![Aturan logging RouterOS](docs/evidence/22-router-logging.png)

**Direktori log per host**

![Direktori log per host](docs/evidence/23-log-tree.png)

**Log dari app-server**

![Log dari app-server](docs/evidence/24-log-app.png)

**Log dari Router-Core**

![Log dari Router-Core](docs/evidence/25-log-router.png)

### Zabbix NMS

**Layanan Zabbix aktif**

![Layanan Zabbix aktif](docs/evidence/31-services.png)

**NOC terhubung ke VLAN 10**

![NOC terhubung ke VLAN 10](docs/evidence/32-noc-vlan10.png)

**Host terdaftar**

![Host terdaftar](docs/evidence/33-hosts.png)

**Uji stress CPU 480 detik**

![Uji stress CPU 480 detik](docs/evidence/34-stress.png)

**Lonjakan CPU 100%**

![Lonjakan CPU 100%](docs/evidence/35-cpu-spike.png)

**Problem High CPU utilization**

![Problem High CPU utilization](docs/evidence/36-problem.png)

**Utilisasi memori**

![Utilisasi memori](docs/evidence/37-memory.png)

**Bits received vlan10-corp**

![Bits received vlan10-corp](docs/evidence/38-bandwidth.png)

**Bandwidth In/Out vlan10-corp**

![Bandwidth In/Out vlan10-corp](docs/evidence/39-bandwidth-inout.png)

### Traffic Flow (NetFlow v9)

**Konfigurasi Traffic Flow**

![Konfigurasi Traffic Flow](docs/evidence/41-traffic-flow.png)

**nfcapd di UDP 2055**

![nfcapd di UDP 2055](docs/evidence/42-nfcapd.png)

**Trafik uji**

![Trafik uji](docs/evidence/43-test-traffic.png)

**Top 3 sumber**

![Top 3 sumber](docs/evidence/44-top-src.png)

**Top 3 tujuan**

![Top 3 tujuan](docs/evidence/45-top-dst.png)
