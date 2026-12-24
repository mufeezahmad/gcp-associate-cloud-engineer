# Code Deployment, Runtime & Entry Point

## Simple Explanation
When you put code into a Cloud Run Function, three key settings make it actually work:
1. **Runtime:** The programming language engine that runs your code (like **Node.js 22**, Python, or Go).
2. **Code Deployment:** The process where Google takes your source files (like `index.js` and `package.json`), installs the needed libraries (`sharp`, `@google-cloud/storage`, etc.), packages everything into a runnable container, and makes it live.
3. **Entry Point:** The exact function name inside your code that Google should call when a trigger fires—like telling someone *"start reading on Chapter 1."*

---

## Purpose
So Google Cloud knows **how to build your app**, **which language environment to use**, and **which exact function to execute** when an event arrives.

---

## What It Does
- **Reads `package.json`:** Automatically downloads all required dependencies (such as `@google-cloud/functions-framework`, `@google-cloud/storage`, `@google-cloud/pubsub`, and `sharp`) during build time.
- **Builds & Deploys:** Compiles/packages your code behind the scenes (using Cloud Build / Artifact Registry) and activates the new revision.
- **Matches the Entry Point:** Links the configured Entry Point name (e.g., `memories-thumbnail-creator`) to `functions.cloudEvent('memories-thumbnail-creator', ...)` in `index.js`. If these two names do not match, deployment or execution fails!

---

## How I Used It in My Labs
In **Challenge Lab `GSP315` (Task 3)**:
- Selected **Node.js 22** as the Runtime.
- Set the **Entry point** to `memories-thumbnail-creator` to match the CloudEvent handler in `index.js`.
- Added `index.js` and `package.json` in the inline editor and deployed the live function in `us-east4`.
