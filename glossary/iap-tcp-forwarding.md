# Identity-Aware Proxy (IAP) TCP Forwarding

## Simple Explanation
Normally, to SSH into a server, that server needs a public IP address and port 22 open to the internet—which invites hackers and bots to try breaking in all day.

**Google Cloud IAP (Identity-Aware Proxy) TCP Forwarding** solves this! Think of IAP as **Google's private armored tunnel**:
1. First, Google checks your **IAM identity** (who you are and whether you have permission to connect).
2. Only after you pass that security check does Google securely tunnel your SSH connection straight to your VM's **private internal IP**—even if the VM has **no external IP address at all**!

> **Magic IP Range to memorize for the ACE exam:** **`35.235.240.0/20`** is Google's official IP range for IAP TCP forwarding. Your firewall rule must allow ingress `tcp:22` from `35.235.240.0/20`.

---

## Purpose
Allows administrators to securely SSH (or RDP) into private VMs without assigning public IP addresses or opening SSH to the open internet (`0.0.0.0/0`).

---

## What It Does
- Authenticates and authorizes users via **Google Cloud IAM** before forwarding any TCP traffic.
- Wraps SSH traffic inside an encrypted HTTPS tunnel from your machine / Cloud Shell to Google's `35.235.240.0/20` proxy servers, and then into your VPC.
- Works seamlessly with one flag: `gcloud compute ssh <VM> --tunnel-through-iap` (and supports `--troubleshoot` for diagnosing connection/firewall issues).

---

## How I Used It in My Labs
In **Challenge Lab `GSP322`**:
- Created an ingress firewall rule allowing `tcp:22` strictly from **`35.235.240.0/20`** to the tagged `bastion` VM.
- Connected securely from Cloud Shell into the private `bastion` host using:
  ```bash
  gcloud compute ssh bastion --zone=us-east4-c --tunnel-through-iap
  ```
