---
name: network-diagram
description: Build network diagrams for Draw.io. Guides through topology questions then outputs ready-to-import XML following SWECOM naming conventions, layout hierarchy, legend, and title block.
---

# Network Diagram Skill

When invoked, follow these 5 steps in order. Do not skip steps or combine them.

## Step 1 — Identify diagram type

Ask the user:
> "Which diagram type are you building?
> - PHY — Physical topology (full port-level detail)
> - HLD — High Level Design (existing or target state)
> - L2-POP — Layer 2 POP design
> - LOGICAL — Logical / IP design
> - MPLS-PRE — MPLS client pre-migration
> - MPLS-POST — MPLS client post-migration
> - TRANSMISSION — Transmission / WAN links"

Wait for the answer before proceeding.

## Step 2 — Gather metadata

Ask for each field one message at a time:
1. "What is the diagram title? (will be uppercased)"
2. "What is the date? (DD-MM-YYYY, or press enter for today)"
3. "What is the location? (city or site name)"
4. "Who is the client? (e.g. INTERNAL SWECOM, ABN, SORESTO)"
5. "What services does this diagram cover? (for the DESCRIPTION field)"
6. "What version number? (default: 01)"

## Step 3 — Gather topology

[See per-template question sets in the TEMPLATES section below]

## Step 4 — Generate XML

[See STYLE GUIDE and TEMPLATES sections below]
Output the complete XML in a fenced code block labeled `xml`.
Always include title block, legend, and all devices with connectors.

## Step 5 — Import instructions

After the XML, always add:
> **To import:** Open Draw.io → Extras → Edit Diagram → select all → paste XML → OK.
> Or: File → Import from → Device → select a .xml file if you saved it first.

---

## STYLE GUIDE

Enforce these rules on every diagram you generate, regardless of template type.

### Title Block
Place in bottom-left of the diagram (x=20, y=730 for A4 landscape: 1169×827).
Always include all 6 fields:

```
TITLE:       [DIAGRAM TITLE IN CAPS]
DATE:        [DD-MM-YYYY]
CREATED BY:  FORYOUNG EUSTACE
VERSION:     [01 by default]
DESCRIPTION: [SERVICES COVERED]
LOCATION:    [CITY/SITE IN CAPS]
CLIENT:      [CLIENT NAME IN CAPS]
```

In XML, render each field as a separate text cell at y positions 730, 750, 770, 790, 810, 830, 850.

### Device Naming Rules
Apply these patterns to every device label:
| Device category | Format | Examples |
|---|---|---|
| Core / WAN / Security | `FUNCTION-LOCATION` | `FORTIGATE-CORE`, `DOUALA-IGW`, `BRAS-PPPOE`, `BRAS-CORP` |
| Distribution / Access switches | `TYPE_LOCATION` | `SWITCH_YASSA`, `CORE_SWITCH_YDE`, `SW-AKWA-DIST_2` |
| Vendor-prefixed / specialty | `VENDOR-LOCATION-ROLE` | `MIKROTIK-AKWA-MPLS-TEST1`, `OLT-AKWA` |

Convert user-supplied names to ALL CAPS.

### Port Labeling
- Label both ends of every connector.
- Use Cisco abbreviations: `G` = GigabitEthernet, `Te` = TenGigabitEthernet, `Fa` = FastEthernet, `SFP`, `ETHER`
- Format: `G1/0/14` (no spaces)
- If the user does not provide port numbers, ask before generating XML.

### Legend
Place in top-right corner (x=900, y=20). Include only the shape types present in the current diagram, drawn from this set:
- ISR Router
- BRAS Device
- Core ISP Router
- Firewall
- CE Router
- L3 Switch
- Access Switch
- OLT
- Ethernet cable

### Layout Hierarchy
Position devices top-to-bottom in these tiers. Use y-coordinates:
| Tier | y range | Examples |
|---|---|---|
| ISP / WAN | 50–150 | `DOUALA-IGW`, ISP cloud |
| Core | 200–300 | Firewall, Core Router, BRAS |
| Distribution | 350–450 | Distribution switches |
| Access | 500–650 | Access switches, OLT, CPE, MikroTik |

Spread devices horizontally with 150px gaps between siblings.

### Cisco 16 Stencil Setup (one-time, include reminder at end of first diagram)
The user must enable the Cisco 16 library before first import:
1. Draw.io → **View → Shapes**
2. Scroll to **Networking** → enable **Cisco 16** → Apply
3. To verify a shape style string: right-click shape → **Edit Style**
4. If a shape renders as a plain rectangle after XML import: Cisco 16 library is not enabled.

### Shape Style Mappings (Cisco 16)
Use these exact Draw.io styles per device type:

| Device type | style value |
|---|---|
| Router (ISR / Core / CE) | `shape=mxgraph.cisco_16.routers.router;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;` |
| Firewall | `shape=mxgraph.cisco_16.firewalls.firewall;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;` |
| BRAS | `shape=mxgraph.cisco_16.routers.broadband_router;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;` |
| L3 Switch | `shape=mxgraph.cisco_16.switches.layer_3_switch;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;` |
| Access Switch | `shape=mxgraph.cisco_16.switches.workgroup_switch;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;` |
| OLT | `shape=mxgraph.cisco_16.optical.optical_amplifier;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;` |
| MikroTik | `shape=mxgraph.cisco_16.routers.router;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#AE4132;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;` |

Connector style (all links): `endArrow=none;html=1;strokeWidth=2;`

---

## XML PATTERNS

Use these patterns as building blocks. Replace `{{ID}}`, `{{LABEL}}`, `{{X}}`, `{{Y}}` with actual values. IDs must be unique integers starting from 2.

### Document wrapper (always wrap the full output in this)
```xml
<mxGraphModel dx="1422" dy="762" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1169" pageHeight="827" math="0" shadow="0">
  <root>
    <mxCell id="0" />
    <mxCell id="1" parent="0" />
    {{CONTENT}}
  </root>
</mxGraphModel>
```

### Device shape (router / firewall / switch — swap style per STYLE GUIDE table)
```xml
<mxCell id="{{ID}}" value="{{LABEL}}" style="{{DEVICE_STYLE}}" vertex="1" parent="1">
  <mxGeometry x="{{X}}" y="{{Y}}" width="50" height="50" as="geometry" />
</mxCell>
```

### Connector between two devices
```xml
<mxCell id="{{EDGE_ID}}" value="" style="endArrow=none;html=1;strokeWidth=2;" edge="1" source="{{SOURCE_ID}}" target="{{TARGET_ID}}" parent="1">
  <mxGeometry relative="1" as="geometry" />
</mxCell>
```

### Port label on source end of connector
```xml
<mxCell id="{{ID}}" value="{{PORT_A}}" style="edgeLabel;html=1;align=center;verticalAlign=middle;resizable=0;points=[];" vertex="1" connectable="0" parent="{{EDGE_ID}}">
  <mxGeometry x="-0.7" relative="1" as="geometry"><Array as="offset"><mxPoint y="-10"/></Array></mxGeometry>
</mxCell>
```

### Port label on target end of connector
```xml
<mxCell id="{{ID}}" value="{{PORT_B}}" style="edgeLabel;html=1;align=center;verticalAlign=middle;resizable=0;points=[];" vertex="1" connectable="0" parent="{{EDGE_ID}}">
  <mxGeometry x="0.7" relative="1" as="geometry"><Array as="offset"><mxPoint y="-10"/></Array></mxGeometry>
</mxCell>
```

### Title block text cell (repeat for each field, incrementing y by 20)
```xml
<mxCell id="{{ID}}" value="{{FIELD}}: {{VALUE}}" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;whiteSpace=wrap;" vertex="1" parent="1">
  <mxGeometry x="20" y="{{Y}}" width="450" height="20" as="geometry" />
</mxCell>
```

### Legend item (icon + label pair, stack vertically with 60px gaps starting at x=950, y=30)
```xml
<mxCell id="{{ID}}" value="" style="{{DEVICE_STYLE}}" vertex="1" parent="1">
  <mxGeometry x="950" y="{{Y}}" width="30" height="30" as="geometry" />
</mxCell>
<mxCell id="{{ID2}}" value="{{LEGEND_LABEL}}" style="text;html=1;align=left;verticalAlign=middle;" vertex="1" parent="1">
  <mxGeometry x="990" y="{{Y}}" width="120" height="30" as="geometry" />
</mxCell>
```

---

## TEMPLATES

### PHY — Physical Topology

**Questions to ask in Step 3:**
1. "List your devices. For each one give: name, type (router/firewall/switch-L3/switch-L2/bras/olt/mikrotik), and network tier (ISP/Core/Distribution/Access)."
2. "List every connection. For each one give: Device A name, port on A, Device B name, port on B."

**XML assembly rules:**
- Apply STYLE GUIDE naming conventions to all device labels (uppercase, correct prefix pattern).
- Assign x positions: spread devices within each tier with 150px horizontal gaps, centered on x=585 (page center).
- Assign y positions from the tier table in STYLE GUIDE.
- For every connection, generate: one connector edge + two port label cells.
- Add title block (6 fields) and legend (include only device types present).

**Example — 3-device core segment:**
```xml
<mxGraphModel dx="1422" dy="762" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1169" pageHeight="827" math="0" shadow="0">
  <root>
    <mxCell id="0" /><mxCell id="1" parent="0" />
    <mxCell id="2" value="DOUALA-IGW" style="shape=mxgraph.cisco_16.routers.router;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;" vertex="1" parent="1">
      <mxGeometry x="560" y="80" width="50" height="50" as="geometry" />
    </mxCell>
    <mxCell id="3" value="FORTIGATE-CORE" style="shape=mxgraph.cisco_16.firewalls.firewall;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;" vertex="1" parent="1">
      <mxGeometry x="410" y="230" width="50" height="50" as="geometry" />
    </mxCell>
    <mxCell id="4" value="BRAS-PPPOE" style="shape=mxgraph.cisco_16.routers.broadband_router;sketch=0;html=1;pointerEvents=1;dashed=0;fillColor=#036897;strokeColor=#ffffff;strokeWidth=2;verticalLabelPosition=bottom;verticalAlign=top;align=center;" vertex="1" parent="1">
      <mxGeometry x="710" y="230" width="50" height="50" as="geometry" />
    </mxCell>
    <mxCell id="5" value="" style="endArrow=none;html=1;strokeWidth=2;" edge="1" source="2" target="3" parent="1">
      <mxGeometry relative="1" as="geometry" />
    </mxCell>
    <mxCell id="6" value="Te0/0/0" style="edgeLabel;html=1;align=center;verticalAlign=middle;resizable=0;points=[];" vertex="1" connectable="0" parent="5">
      <mxGeometry x="-0.7" relative="1" as="geometry"><Array as="offset"><mxPoint y="-10"/></Array></mxGeometry>
    </mxCell>
    <mxCell id="7" value="Port31" style="edgeLabel;html=1;align=center;verticalAlign=middle;resizable=0;points=[];" vertex="1" connectable="0" parent="5">
      <mxGeometry x="0.7" relative="1" as="geometry"><Array as="offset"><mxPoint y="-10"/></Array></mxGeometry>
    </mxCell>
    <mxCell id="50" value="TITLE: SWECOM CORE PHYSICAL SOLUTION DIAGRAM" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;" vertex="1" parent="1">
      <mxGeometry x="20" y="730" width="450" height="20" as="geometry" />
    </mxCell>
    <mxCell id="51" value="DATE: 19-04-2026" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;" vertex="1" parent="1">
      <mxGeometry x="20" y="750" width="450" height="20" as="geometry" />
    </mxCell>
    <mxCell id="52" value="CREATED BY: FORYOUNG EUSTACE" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;" vertex="1" parent="1">
      <mxGeometry x="20" y="770" width="450" height="20" as="geometry" />
    </mxCell>
    <mxCell id="53" value="VERSION: 01" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;" vertex="1" parent="1">
      <mxGeometry x="20" y="790" width="450" height="20" as="geometry" />
    </mxCell>
    <mxCell id="54" value="DESCRIPTION: ALL SERVICES" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;" vertex="1" parent="1">
      <mxGeometry x="20" y="810" width="450" height="20" as="geometry" />
    </mxCell>
    <mxCell id="55" value="LOCATION: DOUALA" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;" vertex="1" parent="1">
      <mxGeometry x="20" y="830" width="450" height="20" as="geometry" />
    </mxCell>
    <mxCell id="56" value="CLIENT: INTERNAL SWECOM" style="text;html=1;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;" vertex="1" parent="1">
      <mxGeometry x="20" y="850" width="450" height="20" as="geometry" />
    </mxCell>
  </root>
</mxGraphModel>
```

---

### HLD — High Level Design

**Questions to ask in Step 3:**
1. "List all sites or nodes to include (name and city/location)."
2. "List the interconnects between sites. Format: Site A → Site B (no port detail needed for HLD)."
3. "Is this an EXISTING or TARGET state diagram?"

**XML assembly rules:**
- Use L3 Switch shape for all site nodes.
- No port labels needed — connectors show link type as edge label if provided (e.g. "Fibre", "MPLS").
- Group sites by region horizontally (Douala left, Yaounde centre, South West right).
- Add title block and legend.

---

### L2-POP — Layer 2 POP Design

**Questions to ask in Step 3:**
1. "What is the POP location?"
2. "List the core/distribution switches at this POP (name and model if known)."
3. "List the access switches connected to this POP (name, uplink port on distribution switch, downlink port on access switch)."
4. "Are there any OLT or MPLS devices at this POP? If so list them with their uplink ports."

**XML assembly rules:**
- Core/distribution switches in Distribution tier (y=380).
- Access switches and OLT in Access tier (y=520).
- Label every connector with port numbers on both ends.
- Use L3 Switch style for distribution, Access Switch style for access, OLT style for OLT.
- Add title block and legend.

---

### LOGICAL — Logical / IP Design

**Questions to ask in Step 3:**
1. "List all devices (name, type, location)."
2. "List all subnets or VLANs (ID/name and CIDR)."
3. "For each device, list which subnets/VLANs it connects to and the interface IP address."
4. "List routing relationships (which devices peer with which, and via what protocol: OSPF/BGP/static)."

**XML assembly rules:**
- Use same device shapes as PHY.
- Show subnet/VLAN as a labelled rectangle (style: `rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;`) between connected devices.
- Label each connector with the IP address on that interface.
- Show routing protocol as an edge label where applicable.
- Add title block and legend.

---

### MPLS-PRE — MPLS Client Pre-Migration

**Questions to ask in Step 3:**
1. "What is the client name?"
2. "List the client CE routers (name, location, model if known)."
3. "Which SWECOM PE routers do the CEs connect to? List each CE→PE pair with the interface on each side."
4. "What services are carried on this MPLS circuit? (e.g. internet, voice, IPTV)"
5. "What is the current VRF name?"

**XML assembly rules:**
- SWECOM PE routers at Core tier (y=230). Client CE routers at Distribution tier (y=380).
- Client site devices (CPE, switches) at Access tier (y=520) if any.
- Label connectors with interface IDs on both ends.
- Add a text annotation for VRF name near the PE→CE link.
- Add title block and legend. Set CLIENT field to the client name.
- Page name format: `MPLS [CLIENT] PRE`

---

### MPLS-POST — MPLS Client Post-Migration

**Questions to ask in Step 3:**
Same as MPLS-PRE, then additionally:
1. "What changes after migration? (new PE, new CE, new interfaces, new VRF?)"
2. "What is the new VRF name if changed?"

**XML assembly rules:**
- Same layout as MPLS-PRE.
- Show new/changed elements with a dashed connector style: `endArrow=none;html=1;strokeWidth=2;dashed=1;`
- Annotate changed items with "(POST)" suffix in the label.
- Page name format: `MPLS [CLIENT] POST`

---

### TRANSMISSION — Transmission / WAN Links

**Questions to ask in Step 3:**
1. "List all WAN endpoints (name, site, city)."
2. "List all WAN links: Endpoint A → Endpoint B, link type (fibre/microwave/leased line), and capacity (e.g. 1Gbps, 100Mbps)."
3. "Are any links redundant or backup paths? If so, which ones?"

**XML assembly rules:**
- Place endpoints as router shapes spread across the page geographically (left=west, right=east roughly).
- Label each connector with link type and capacity (e.g. "Fibre — 1Gbps").
- Show redundant/backup links as dashed connectors.
- Add title block and legend.
