---
name: bill-payment-platform
description: >
  Use when working on the JENEUS CO LTD / THE FORYOUNG'S bill payment platform
  at C:\JENEUS FILES\BILL PAYMENT — a single-file HTML app for managing monthly
  utility billing (Internet & Water) and House Rent with Local Storage persistence.
metadata:
  type: project
  repo: https://github.com/eforyoung/bill-payment-platform
---

# Bill Payment Platform — Skill Guide

## Location
`C:\JENEUS FILES\BILL PAYMENT\billing-platform.html`

## What It Does
A single-file HTML app for building administrators to manage:
- **Clients** — register tenants with Internet/Water/Rent services
- **Internet Bills** — fixed 10,000 XAF/mo, multi-month support, auto arrears consolidation
- **Water Bills** — meter reading entry. If consumption > 0: (current - prev) × 700 + 1,000 elec + 2,000 pump. If consumption = 0: (780 + 150) ÷ N water tenants + 1,000 elec + 2,000 pump (default tax share)
- **Rent Bills** — multi-month rent with due dates
- **Payments** — history filtered by period/service
- **Reports** — monthly P&L with provider costs reconciliation
- **Terms & Conditions** — editable standard terms displayed on receipts
- **Receipts** — printable branded receipts with terms on payment
- **Payment Date Picker** — set actual payment date when marking bills paid

## Data
- All data stored in **localStorage** (prefix: `bp_`)
- **GitHub sync** (3 methods in the Reports → Data Backup & Sync section):
  1. **💾 Save to Repo (HTML)** — downloads a copy of the HTML file with ALL data embedded inside it. Replace the repo file and `git commit && git push`.
  2. **Export / Import JSON** — download/upload a `.json` backup file.
  3. **☁️ GitHub API Sync** — direct push/pull to GitHub via the Contents API (see below).
- All 3 methods zero dependencies, work offline in any browser
- 3 sample clients pre-loaded on first visit

## GitHub API Sync

Located in the **Reports** panel → **Data Backup & Sync** section. Provides direct push/pull to/from a GitHub repository using the [GitHub Contents API](https://docs.github.com/en/rest/repos/contents).

### Setup
1. **GitHub Token**: Create a [Personal Access Token](https://github.com/settings/tokens) with `repo` scope or `Contents: read and write`.
2. **Repository**: `eforyoung/bill-payment-platform`
3. **Branch**: `main` (default)
4. **File Path**: where to store the billing data JSON in your repo (e.g. `data/billing-data.json`)

All settings are persisted in localStorage and survive page reloads.

### Usage
- **☁️ Save to GitHub** — serializes all `bp_*` localStorage data and pushes it to the repo file. Creates the file if it doesn't exist, updates it if it does.
- **⬇️ Load from GitHub** — fetches the data file from the repo, replaces all `bp_*` localStorage keys with the downloaded data, then reloads the page.

### Cross-device workflow
1. Configure the same GitHub repo/token on both devices
2. On device A: click **Save to GitHub** after entering data
3. On device B: click **Load from GitHub** to get the latest data
4. Both devices stay in sync

**Note:** The token is stored in localStorage. Keep your browser secure.

## Quick Reference
| Service | Rate | Calculation |
|---------|------|-------------|
| Internet | 10,000 XAF/mo | Fixed per client, multi-month support |
| Water | Variable | consumption > 0: (current - prev) × 700 + 1,000 + 2,000; consumption = 0: (780 + 150) ÷ N water tenants (default tax share) |
| Rent | Per client setting | rentAmount × months |

## Key Functions
- `DB.get(table)`, `DB.set(table, data)`, `DB.nextId(table)` — data layer
- `formatNum(n)` — format as `12,345 XAF`
- `renderDashboard()`, `renderClients()`, etc. — per-section renderers
- `markPaid(billId)` — mark paid + show receipt
- `showReceipt(billId)` — display receipt modal
- `printReceipt()` — open print-friendly receipt window
- `saveToRepo()` — embed all localStorage data into HTML file and download
- `exportData()` / `importData(event)` — JSON backup/restore
- `getAllBpData()` / `setAllBpData()` — serialize/deserialize all `bp_*` localStorage keys
- `githubSyncPush()` — push all `bp_*` data to GitHub via Contents API
- `githubSyncPull()` — pull data from GitHub and replace local `bp_*` storage

## Files in Git
```
billing-platform.html       (main app — data travels inside this file)
docs/superpowers/specs/     (design document)
docs/superpowers/plans/     (implementation plan)
.superpowers/brainstorm/    (brainstorming artifacts)
```

## Notes
- Brand: **THE FORYOUNG'S**
- Currency: **XAF**
- Optional notes/comments field on all bills
- Internet billing auto-detects unpaid previous months and offers consolidation
- First water reading for a new client must be entered manually; subsequent readings auto-fill from the last recorded value
- Standard T&C include: all prices in XAF, residential rent, no VAT applicable
- Payment date picker allows setting actual payment date (not just today)
- Receipts show meter breakdown for water and months info for internet/rent
