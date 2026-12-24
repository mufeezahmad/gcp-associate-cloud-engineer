# VPC Firewall Rules (Ingress, Egress & Priority)

## Simple Explanation
A **VPC Firewall Rule** is the **security gatekeeper** standing at the door of your virtual machines, checking every network packet and deciding whether to **ALLOW** or **DENY** it.

Two directions:
- **INGRESS (Incoming):** Traffic coming **into** your VM (for example, a website visitor requesting port `80` or an engineer connecting over SSH port `22`).
- **EGRESS (Outgoing):** Traffic leaving **from** your VM (for example, your VM downloading updates or calling DNS).

> **Priority rule:** Every firewall rule has a number from `0` to `65535`. **Lower number = higher priority (wins first)!** For example, a rule with priority `900` is checked before priority `1000`.

---

## Purpose
To protect servers from attackers by blocking unnecessary ports and only allowing the exact traffic (protocol, port, and source IP range) each server needs.

---

## What It Does
- **Controls ports & protocols:** e.g., `tcp:80` for HTTP web traffic, `tcp:22` for SSH remote terminal access, `tcp:443` for HTTPS.
- **Restricts who can connect (`--source-ranges`):** Only accepts packets from trusted IP ranges (like `35.235.240.0/20` for Google IAP or `192.168.10.0/24` for a management subnet).
- **Avoids "overly permissive" rules:** A rule like `open-access` (`ALLOW: tcp` from `0.0.0.0/0`) leaves every TCP port open to hackers—removing it is a critical first step in securing any cloud network.

---

## How I Used It in My Labs
In **Challenge Lab `GSP322`**:
- Audited `acme-vpc` and **deleted the dangerous `open-access` rule** (`INGRESS`, `ALLOW: tcp`).
- Preserved the existing egress lockdown (`priority 900` allow-list + `priority 1000` `deny-all-egress`).
- Created three strict ingress rules:
  1. `tcp:22` from `35.235.240.0/20` (IAP only → `bastion`)
  2. `tcp:80` from `0.0.0.0/0` (public web traffic → `juice-shop`)
  3. `tcp:22` from `192.168.10.0/24` (internal management subnet → `juice-shop`)
