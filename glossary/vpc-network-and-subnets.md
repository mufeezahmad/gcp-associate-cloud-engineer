# VPC Network, Subnets & CIDR Ranges

## Simple Explanation
**VPC** stands for **Virtual Private Cloud**. Think of it as your **own private, fenced-off neighborhood** inside Google Cloud where all your servers live and talk to each other.

Inside that neighborhood:
- A **Subnet** is an individual **street** inside your VPC (for example, one street for management servers like `acme-mgmt-subnet`, and another street for web servers like `juice-shop`).
- A **CIDR Range** (like `192.168.10.0/24`) is the **house-number range** assigned to that street.
  - `/24` means about 256 IP addresses (`192.168.10.0` to `192.168.10.255`).
  - `0.0.0.0/0` means **every IP address on the entire internet** (use very carefully!).

---

## Purpose
VPCs and subnets isolate your cloud resources from other customers, organize servers by role (management vs. application vs. database), and let you control exactly which networks can talk to each other.

---

## What It Does
- **Isolates traffic:** VMs inside `acme-vpc` communicate privately over internal IPs without touching the public internet.
- **Regional subnets:** In GCP, a VPC is global, while each **subnet** lives in a specific **region** (e.g., `acme-mgmt-subnet` in `us-east4`).
- **Enables precise firewall rules:** Because the management subnet has its own CIDR (`192.168.10.0/24`), you can tell your firewall: *"Only allow SSH from this management street, not from anywhere else!"*

---

## How I Used It in My Labs
In **Challenge Lab `GSP322`**:
- Inspected the custom VPC **`acme-vpc`** and discovered the CIDR range of **`acme-mgmt-subnet`** (`192.168.10.0/24` in `us-east4`) using `gcloud compute networks subnets list`.
- Used `192.168.10.0/24` as the strict `--source-ranges` for internal SSH into `juice-shop` (`192.168.11.2`).
