---
name: EVE-NG Automation Lab Setup
description: Current lab uses NX-OS 9K (not CSR 1000v) and Alpine Linux (not Ubuntu) as the management VM
type: project
originSessionId: 12a61f88-772d-4561-8f58-4eb7990ad799
---
Network Automation lab in EVE-NG uses:
- **Network devices**: Cisco NX-OS 9K (replacing the CSR 1000v shown in the diagram)
- **Management VM**: Alpine Linux (replacing the Ubuntu/generic Linux shown in the diagram)
- **Diagram file**: `C:\Network Studies\CCNP\CCNP-AUTO-STUDIES-DIAGRAM.drawio`
- **Management network**: 192.168.1.0/24 — Alpine at .100, SW1 at .1, SW2 at .2
- **Automation protocols in use**: NX-API (HTTP/JSON), NETCONF (SSH:830), RESTCONF (HTTPS:443)
- **Python libraries**: ncclient, requests, paramiko, xmltodict

**Why:** User confirmed this is their actual lab build, different from what the diagram originally showed.
**How to apply:** When giving lab advice or commands for this user, always target NX-OS syntax and Alpine Linux (`apk` package manager, not `apt`).
