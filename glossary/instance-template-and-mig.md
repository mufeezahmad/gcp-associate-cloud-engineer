# Instance Templates, Startup Scripts & Managed Instance Groups (MIGs)

## Simple Explanation
Instead of manually creating and configuring 10 identical web servers one by one:
- A **Startup Script** is an automatic "first-boot checklist" (like installing Apache and writing `index.html`) that runs automatically the moment a VM turns on.
- An **Instance Template** (`lb-backend-template`) is a **cookie cutter / blueprint** that saves every VM setting (machine type `e2-medium`, Debian 12 image, network tag `allow-health-check`, and startup script).
- A **Managed Instance Group (MIG)** (`lb-backend-group`) is an **automated factory** that uses that blueprint to stamp out identical VMs, automatically replaces any VM that crashes (**autohealing**), and can add/remove VMs when traffic spikes (**autoscaling**).

---

## Purpose
Eliminates manual server setup, ensures every web server in a fleet is 100% identical, and keeps your application alive automatically even if a VM fails.

---

## What It Does
- **Instance Templates are immutable:** Once created, you don't edit a template—you create a new version so deployments stay predictable and reproducible.
- **GCP Metadata Server (`169.254.169.254`):** Inside a startup script, a VM can query `http://169.254.169.254/computeMetadata/v1/instance/name` (with header `Metadata-Flavor:Google`) to discover its own auto-generated MIG hostname (like `lb-backend-group-8jcz`).
- **Best practice for CLI startup scripts:** Use `--metadata-from-file=startup-script=/tmp/script.sh` with `set +H` so Bash `!` history expansion never breaks `#!/bin/bash`!

---

## How I Used It in My Labs
In **Challenge Lab `GSP313`**:
- Created `lb-backend-template` (`e2-medium`, `debian-12`, tag `allow-health-check`, Apache + Metadata hostname startup script).
- Created a 2-VM Managed Instance Group (`lb-backend-group` in `us-east4-c`) that automatically spawned `lb-backend-group-01p1` and `lb-backend-group-8jcz`.
