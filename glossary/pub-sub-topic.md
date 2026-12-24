# Pub/Sub Topic

## Simple Explanation
**Pub/Sub** stands for **Publish / Subscribe**. Imagine a **digital bulletin board** or a **newsletter**:
- A **Publisher** posts a message onto a **Topic** (the bulletin board).
- Any **Subscriber** listening to that topic automatically receives the message.

The sender and receiver do not need to know about each other or be online at the exact same millisecond—Pub/Sub safely holds and delivers the messages in between.

---

## Purpose
Pub/Sub decouples (separates) different parts of an application so they can communicate reliably, handle sudden traffic spikes, and scale independently without breaking each other.

---

## What It Does
- **Topic:** A named channel (like `topic-memories-653`) where messages are sent.
- **Publisher:** Any service or function that sends a message to the topic (e.g., *"Hey, `map_64x64_thumbnail.jpg` is ready!"*).
- **Subscription:** A listener attached to the topic that pulls or receives those messages so another service can act on them (for example, updating a database or sending an email).

---

## How I Used It in My Labs
In **Challenge Lab `GSP315` (Tasks 2 & 3)**:
- I created a Pub/Sub topic named `topic-memories-653`.
- After my Cloud Run Function finished creating a 64×64 thumbnail, it published the new thumbnail's filename as a message to `topic-memories-653` so downstream services in the *Memories* app could be notified.
