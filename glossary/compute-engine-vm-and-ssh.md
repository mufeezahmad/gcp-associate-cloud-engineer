# Compute Engine VMs, Internal vs. External IPs & SSH

## Simple Explanation
**Compute Engine** is Google Cloud's service for renting virtual computers (**Virtual Machines / VMs**) in the cloud—just like having a Linux or Windows computer running in a Google data center.

Key terms you see on every VM:
- **Machine Type (`e2-micro`):** The size of the virtual computer (how many CPUs and how much RAM). `e2-micro` is small and cost-effective for lightweight tasks like a bastion host or small web app.
- **Internal IP (`192.168.10.2`):** The VM's private address *inside* your VPC network. Only other resources in your VPC (or IAP) can reach it.
- **External IP:** A public internet address. A public website (`juice-shop`) needs one, whereas a private `bastion` host does **not**.
- **SSH (Secure Shell, `tcp/22`):** An encrypted remote terminal connection that lets you log in and run Linux commands on a VM.

---

## Purpose
Gives you full control over an operating system (like Debian Linux) to run web servers, bastion hosts, or custom applications in the cloud.

---

## What It Does
- **Lifecycle control:** VMs can be `RUNNING` or `TERMINATED` (stopped to save compute costs until needed).
- **Automatic SSH key management:** When you run `gcloud compute ssh`, `gcloud` automatically generates an RSA public/private SSH key pair (`~/.ssh/google_compute_engine`), uploads your public key to the VM or project metadata, and connects securely—no manual password typing needed!
- **`--internal-ip` flag:** Tells `gcloud compute ssh` to connect to another VM using its private VPC address (e.g., `192.168.11.2`) rather than trying to go over the public internet.

---

## How I Used It in My Labs
In **Challenge Lab `GSP322`**:
- Listed VMs (`bastion` and `juice-shop`, both `e2-micro` in `us-east4-c`), started `bastion`, attached network tags to both VMs, and performed a two-hop SSH session (`--tunnel-through-iap` → `bastion`, then `--internal-ip` → `juice-shop`).
