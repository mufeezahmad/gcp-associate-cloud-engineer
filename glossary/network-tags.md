# VM Network Tags & Target Tags

## Simple Explanation
Think of a **Network Tag** as a **colored wristband** you put on a Virtual Machine (VM)—like `"http-server"` or `"grant-ssh-iap-ingress-ql-178"`.

When you create a VPC Firewall Rule, you can set a **Target Tag**, which tells the firewall:
> *"Only apply this rule to VMs wearing this exact wristband!"*

---

## Purpose
Without network tags, an ingress firewall rule applies to **every VM in the entire VPC**. Network tags let you give **different firewall rules to different servers** in the same network cleanly and safely.

---

## What It Does
- **Targets specific VMs:** Your web server (`juice-shop`) gets the HTTP tag so port 80 opens *only* on the web server—not on your bastion or database servers.
- **Appends cleanly:** Running `gcloud compute instances add-tags` adds new tags to a VM without erasing its existing tags.
- **Must match character-for-character:** The `--target-tags` on the firewall rule and the `--tags` attached to the VM must match identically, or traffic will stay blocked.

---

## How I Used It in My Labs
In **Challenge Lab `GSP322`**:
- Attached `grant-ssh-iap-ingress-ql-178` to **`bastion`** so *only* `bastion` accepts IAP SSH traffic.
- Attached `grant-http-ingress-ql-178` and `grant-ssh-internal-ingress-ql-178` to **`juice-shop`** so *only* `juice-shop` accepts public HTTP traffic and internal SSH from `acme-mgmt-subnet`.
- Learned firsthand why exact tag naming matters by auditing VM tags with `gcloud compute instances describe ... --format="value(tags.items)"`.
