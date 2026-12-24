# Network Load Balancer (L4) vs. Application Load Balancer (L7)

## Simple Explanation
Imagine a busy restaurant with 3 kitchens (`web1`, `web2`, `web3`). A **Load Balancer** is the **front-desk host** who gives customers one single phone number (one IP address) and spreads incoming orders evenly across all healthy kitchens so no single server gets overwhelmed.

Google Cloud has two main types of external load balancers:
1. **Network Load Balancer (Layer 4 — TCP/UDP Passthrough):**
   - **Regional** (works inside one region like `us-east4`).
   - Acts like a fast mail sorter that only looks at the envelope (IP + port like `TCP:80`) and passes traffic straight to VMs in a **Target Pool** (`www-pool`).
2. **Application Load Balancer (Layer 7 — HTTP/HTTPS):**
   - **Global** (gives you one global Anycast IP `lb-ipv4-1` that routes users anywhere in the world to the closest healthy backend!).
   - Smart enough to read the actual HTTP web request (URLs like `/images` vs. `/api`), terminate SSL/TLS, and send traffic to **Managed Instance Groups** via a **URL Map** and **Target HTTP Proxy**.

---

## Purpose
Keeps websites fast, reliable, and highly available—if one VM crashes, the load balancer automatically stops sending traffic to it and routes users to the healthy VMs without downtime.

---

## What It Does
| Feature | Network Load Balancer (Passthrough) | Application Load Balancer (HTTP/HTTPS) |
| :--- | :--- | :--- |
| **OSI Layer** | Layer 4 (TCP / UDP) | Layer 7 (HTTP / HTTPS) |
| **Scope** | Regional (`us-east4`) | Global (Anycast IP) |
| **Backend Used in Lab** | Target Pool (`www-pool`: `web1`, `web2`, `web3`) | Backend Service + Managed Instance Group (`lb-backend-group`) |
| **URL-Based Routing?** | No | Yes (via URL Map `web-map-http`) |

---

## How I Used It in My Labs
In **Challenge Lab `GSP313`**:
- Built a **Regional Passthrough Network Load Balancer** (`www-pool` on static IP `network-lb-ip-1`) spreading port-80 traffic across `web1`, `web2`, and `web3`.
- Built a **Global External HTTP Application Load Balancer** (`web-map-http` on global IP `lb-ipv4-1`) routing live browser requests to a Managed Instance Group (`Page served from: lb-backend-group-8jcz`).
