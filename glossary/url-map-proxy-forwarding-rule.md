# Static External IPs, Forwarding Rules, Target Proxies, URL Maps & Backend Services

## Simple Explanation
A Global HTTP Application Load Balancer in Google Cloud works like a **5-step relay race** from the user's browser to your VMs:

1. **Static External IP (`lb-ipv4-1`):** A permanent public address that doesn't change when VMs restart (*Regional* for Network LB, *Global* for HTTP LB).
2. **Forwarding Rule (`http-content-rule`):** The front door listening on that IP and Port (`80`), handing incoming traffic to the proxy.
3. **Target HTTP Proxy (`http-lb-proxy`):** Receives the HTTP connection and asks the URL Map where to route it.
4. **URL Map (`web-map-http`):** The routing directory (like a mall map: *"Send `/videos` to service A, send everything else to `web-backend-service`"*).
5. **Backend Service (`web-backend-service`):** Knows which Managed Instance Groups (`lb-backend-group`) exist, checks their health (`http-basic-check`), and delivers the request to a healthy VM!

---

## Purpose
Separating the frontend IP, proxy, routing rules, and backend server pools lets you scale globally, swap backend VMs with zero downtime, and add path-based routing or SSL certificates later without changing your public IP.

---

## What It Does
- **Ephemeral vs. Static IP:** Ephemeral IPs change if a VM stops/restarts; **Static External IPs** (`network-lb-ip-1`, `lb-ipv4-1`) stay reserved permanently until you release them.
- **Global Anycast Routing:** With a global static IP (`--global`), Google routes visitors onto its private global fiber network as close to the user as possible.
- **Named Ports (`--port-name=http`):** Connects the Backend Service cleanly to the port served by the Managed Instance Group.

---

## How I Used It in My Labs
In **Challenge Lab `GSP313`**:
- Reserved Regional static IP `network-lb-ip-1` (`136.107.56.128`) with forwarding rule `www-rule` for Task 2.
- Wired the complete Global HTTP Load Balancer chain for Task 3: `lb-ipv4-1` (`34.149.84.178`) → `http-content-rule` → `http-lb-proxy` → `web-map-http` → `web-backend-service` → `lb-backend-group`.
