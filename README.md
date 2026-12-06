# 🤖 Agentic Pitch Generator 🚀

https://github.com/user-attachments/assets/966b27a2-a32f-4579-901f-1c6c213544a1

> 🎥 Watch **Agentic Pitch Generator** in action! 🚀

> [!CAUTION]
> The Google Cloud Run deployment, Cloud Storage buckets, and BigQuery datasets are temporary and no longer active once the lab expires. The multi-agent system was deployed and tested successfully on Google Cloud Run.

---

## Table of Contents

- [Introduction](#introduction)
- [Architecture Diagram](#architecture-diagram)
- [Project Structure](#project-structure)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Application Workflow](#application-workflow)
- [Screenshots](#screenshots)
- [Generative AI Capabilities & Integration](#generative-ai-capabilities--integration)
- [AI-Assisted Development](#ai-assisted-development)
- [Google Skills Challenge Lab Reference](#google-skills-challenge-lab-reference)
- [Future Enhancements](#future-enhancements)
- [Resources](#resources)
- [Disclaimer](#disclaimer)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

---

## Introduction

**Agentic Pitch Generator** is a multimodal multi-agent AI system developed as part of hands-on Google Cloud and generative AI learning experiences. It connects a deterministic **Pitch Generator** ADK graph workflow (`pitch-generator`) with a remote **Visual Director** agent (`visual-director`) deployed privately on **Google Cloud Run** over the **Agent2Agent (A2A)** protocol, powered by **Google Agent Development Kit (ADK)**, **Agent Skills**, **Gemini models**, **Cloud Storage**, and **BigQuery AI** (`ObjectRef` and `AI.SCORE`).

The project explores how to orchestrate autonomous micro-agents that transform a raw topic brief into an approved pitch narrative, dynamically load packaged brand rules via a reusable `brand-guidelines` agent skill, render high-impact key visual artifacts with Gemini image models, and evaluate visual brand compliance directly inside BigQuery using `AI.SCORE`.

The repository organizes the multi-agent workspace (`bwg-multi-agent-pitch-generator`), Terraform deployment configurations, FastAPI/A2A application entrypoints, `uv`/`pyproject.toml` dependency manifests, and documentation into a clean, reproducible layout ready for local testing and Cloud Run deployment.

The project demonstrates practical concepts in ADK graph workflow orchestration, Agent2Agent (A2A) service-to-service communication with ID-token authentication, progressive skill loading (`skills/brand-guidelines`), multimodal artifact generation, Python dependency management with `uv`, and BigQuery multimodal object tables (`ObjectRef` + `AI.SCORE`).

This repository documents my implementation and learning with Google Cloud Generative AI, ADK, A2A protocol, Cloud Run, Cloud Storage, and BigQuery AI workflows, including project structure, supporting modules, and learning resources.

---

## Architecture Diagram

The following diagram illustrates the architecture of **Agentic Pitch Generator**, connecting the user and Pitch Generator workflow in Cloud Shell with the private Visual Director A2A service on Cloud Run, Gemini models, Cloud Storage, and BigQuery AI brand-fit scoring:

<img width="966" height="559" alt="Architecture Diagram" src="https://github.com/user-attachments/assets/a851c146-d9a8-4e35-a04d-b199d68c8f75" />

> [!NOTE]
> This diagram reflects the end-to-end multimodal multi-agent flow across Cloud Shell, private Cloud Run A2A execution, Agent Skills, Gemini image rendering, Cloud Storage artifacts, and BigQuery `AI.SCORE` evaluation.

### Architecture Overview

1. **You (Idea + Approval) & Pitch Generator (`Cloud Shell`)**
   - Takes a raw topic brief, orchestrates a deterministic ADK graph workflow (`pitch_generator/agent.py`) to draft and refine the pitch upon user approval, and saves generated key visuals (`key_visual.png`) as artifacts to Cloud Storage.

2. **Visual Director (`Cloud Run`, `private`) & A2A Protocol**
   - Exposes `visual_director` as an authenticated, private Agent2Agent (A2A) service on Google Cloud Run (`fast_api_app.py`), invoked remotely by `pitch-generator` (`call_agent.py`) using a Google Cloud ID token.

3. **Packaged Agent Skill (`brand-guidelines`) & Gemini Models**
   - Dynamically loads brand typography, palette, and composition rules from `visual_director/skills/brand-guidelines` only when needed, then calls Gemini image generation models to render compliant social/pitch key visuals.

4. **Cloud Storage & BigQuery AI (`ObjectRef` & `AI.SCORE`)**
   - Stores rendered key visuals in Cloud Storage and references them without data duplication in BigQuery via `ObjectRef`, scoring visual brand compliance with Gemini using BigQuery's `AI.SCORE` function.

---

## Project Structure

The repository organizes the `bwg-multi-agent-pitch-generator` workspace, both ADK agent packages (`pitch-generator` and `visual-director`), Terraform deployment modules, and repository governance files into a clear layout.

```text
agentic-pitch-generator/                                  # Repository root directory
├── bwg-multi-agent-pitch-generator/                      # Workspace folder for the multi-agent pitch generator
│   ├── pitch-generator/                                  # Orchestrator ADK graph workflow service
│   ├── visual-director/                                  # Remote A2A Visual Director service & brand-guidelines skill
│   └── .gitignore                                        # Excludes secrets, caches and virtual envs
│                                                         
├── CODE_OF_CONDUCT.md                                    # Community conduct guidelines
├── CONTRIBUTING.md                                       # Contribution workflows and guidelines
├── LICENSE                                               # Open-source license terms (Apache-2.0)
├── README.md                                             # Project documentation
└── SECURITY.md                                           # Security vulnerability reporting policy
```

> [!NOTE]
> This tree reflects the repository structure on `main`. Refer to `bwg-multi-agent-pitch-generator/pitch-generator/` and `bwg-multi-agent-pitch-generator/visual-director/` for component implementations.

### Key Components

- `bwg-multi-agent-pitch-generator/pitch-generator/` — Contains the orchestrator ADK graph workflow (`pitch_generator/agent.py`), FastAPI app (`fast_api_app.py`), invocation script (`call_agent.py`), sample output (`key_visual.png`), Terraform configs, and `pyproject.toml`/`uv.lock`.
- `bwg-multi-agent-pitch-generator/visual-director/` — Contains the Visual Director ADK agent (`visual_director/agent.py`), FastAPI/A2A server (`fast_api_app.py`), packaged `skills/brand-guidelines` agent skill, `Dockerfile` for Cloud Run deployment, and `pyproject.toml`/`uv.lock`.
- `bwg-multi-agent-pitch-generator/.gitignore` — Keeps `.env` files, credentials, virtual environments (`.venv/`), `.adk/`, and Python caches (`__pycache__/`) out of version control.
- `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `README.md` and `SECURITY.md` — Define contribution workflows, community standards, project documentation and security-reporting guidelines.

---

## Features

- **Deterministic Multi-Agent Graph Workflow:** Orchestrates specialized ADK micro-agents in `pitch-generator` to draft, review, and approve pitch copy from a raw topic brief.
- **Authenticated Agent2Agent (A2A) Communication:** Exposes `visual-director` as a private Cloud Run service and invokes it remotely over A2A using Google Cloud ID tokens.
- **Progressive Agent Skill Loading:** Packages brand standards inside `visual_director/skills/brand-guidelines` so brand instructions load on demand without bloating baseline context.
- **Multimodal Image Generation & Artifact Persistence:** Equips `visual-director` with a Gemini image generation tool that renders key visuals and saves them as artifacts (`key_visual.png`/Cloud Storage).
- **Zero-Copy BigQuery AI Brand-Fit Scoring:** Evaluates generated key visuals stored in Cloud Storage directly inside BigQuery using `ObjectRef` and `AI.SCORE`.
- **Reproducible `uv` & Terraform Packaging:** Includes `pyproject.toml`, `uv.lock`, `Dockerfile`, and `deployment/terraform` definitions across both services.

> [!NOTE]
> Actual runtime behavior depends on valid Google Cloud credentials, enabled APIs (Cloud Run, Vertex AI, BigQuery, Cloud Storage), IAM permissions, and proper environment configuration.

---

## Tech Stack

| Technology | Purpose |
|---|---|
| **Python & `uv`** | Core programming language and fast, lockfile-driven dependency management (`pyproject.toml`/`uv.lock`) |
| **Google Agent Development Kit (ADK)** | Multi-agent graph orchestration, tool execution, and Agent Skills framework |
| **Agent2Agent (A2A) Protocol** | Standardized cross-service agent discovery and authenticated remote node invocation |
| **Google Cloud Run** | Private serverless container hosting for the `visual-director` A2A microservice |
| **Gemini Models (Image & Multimodal)** | Pitch copy generation, key visual rendering, and multimodal brand compliance scoring |
| **BigQuery AI (`ObjectRef` & `AI.SCORE`)** | Zero-copy multimodal evaluation of Cloud Storage visual artifacts via SQL |
| **Google Cloud Storage (GCS)** | Storage bucket for generated key visual artifacts (`key_visual.png`) |
| **FastAPI, Docker & Terraform** | HTTP/A2A service runtime, container builds, and infrastructure-as-code templates |
| **Git & GitHub** | Version control and source code hosting |

> [!NOTE]
> The table describes the technologies and patterns reflected in the project implementation.

---

## Application Workflow

**Agentic Pitch Generator** is structured around deploying the remote Visual Director A2A service, orchestrating the Pitch Generator workflow, generating key visual artifacts, and scoring brand compliance in BigQuery.

### 1️⃣ Environment & Dependency Setup

- Configure required environment variables (`GOOGLE_CLOUD_PROJECT`, `GOOGLE_CLOUD_LOCATION`, `GOOGLE_GENAI_USE_VERTEXAI`, and `VISUAL_DIRECTOR_URL`) in local `.env` files while keeping `.env` untracked.
- Sync dependencies in each service directory using `uv sync` (or `pip install -e .` via `pyproject.toml`).

### 2️⃣ Deploy Visual Director to Cloud Run (A2A Service)

- Containerize and deploy `bwg-multi-agent-pitch-generator/visual-director` as a private Google Cloud Run service (`--no-allow-unauthenticated`).
- Verify the A2A Agent Card endpoint and configure Cloud Run Invoker IAM permissions for authenticated service-to-service calls.

### 3️⃣ Run Pitch Generator Graph Workflow & A2A Delegation

- Launch `pitch-generator` (`adk web` or `python call_agent.py`) in Cloud Shell with a raw topic brief.
- Approve the generated pitch narrative so `pitch-generator` delegates visual creation over A2A (with an ID token) to `visual-director`.

### 4️⃣ Brand Skill Activation & Key Visual Artifact Generation

- `visual-director` dynamically loads the `brand-guidelines` agent skill, renders a brand-aligned visual with Gemini image generation, and saves `key_visual.png` as an artifact in Cloud Storage.

### 5️⃣ Brand-Fit Evaluation with BigQuery `ObjectRef` & `AI.SCORE`

- Reference the Cloud Storage visual object in BigQuery using `ObjectRef` (without copying image bytes) and run `AI.SCORE` to quantitatively evaluate brand compliance.

---

## Screenshots

This section showcases **Agentic Pitch Generator** in action, including Cloud Shell setup, Cloud Run A2A deployment, Pitch Generator & Visual Director execution, generated key visuals, and BigQuery `AI.SCORE` evaluation.

### Google Cloud Console Dashboard

<img width="1366" height="768" alt="Google Cloud Console Dashboard" src="https://github.com/user-attachments/assets/61e03f23-026a-4c7e-8032-f513fcafe890" />

### ADK Web UI — Pitch Generator

<img width="1366" height="768" alt="ADK Web UI — Pitch Generator" src="https://github.com/user-attachments/assets/2b6fbab5-ae94-4918-92b0-8de0f0f4972b" />

### Pitch Generator Workflow & Traces

<img width="1366" height="768" alt="Pitch Generator Workflow and Traces - 1" src="https://github.com/user-attachments/assets/a9df2225-677c-4c1f-babf-adce6cf74eef" />
<img width="1366" height="814" alt="Pitch Generator Workflow and Traces - 2" src="https://github.com/user-attachments/assets/7d83bd3e-a657-4792-94af-f5d1671ad1ba" />
<img width="1366" height="768" alt="Pitch Generator Workflow and Traces - 3" src="https://github.com/user-attachments/assets/6ee6da69-9f7a-4215-810c-966260514fbd" />
<img width="1366" height="768" alt="Pitch Generator Workflow and Traces - 4" src="https://github.com/user-attachments/assets/1ce3d699-260d-4472-9109-37663d7d5ff7" />

### Cloud Shell Terminal — Pitch Generator Playground

<img width="1366" height="768" alt="Cloud Shell Terminal — Pitch Generator Playground - 1" src="https://github.com/user-attachments/assets/881ad628-66a5-435e-9133-fafcd10ca1f3" />
<img width="1366" height="768" alt="Cloud Shell Terminal — Pitch Generator Playground - 2" src="https://github.com/user-attachments/assets/be5cefff-bc24-4240-b0fa-37102252d417" />
<img width="1366" height="768" alt="Cloud Shell Terminal — Pitch Generator Playground - 3" src="https://github.com/user-attachments/assets/24eed040-dd3c-4d7e-8880-20a8bccd1ce5" />

### ADK Web UI — Visual Director

<img width="1366" height="768" alt="ADK Web UI — Visual Director" src="https://github.com/user-attachments/assets/27b951a0-138b-4dd4-b7a8-0b4f6f93e6d2" />

### Visual Director Workflow & Traces

<img width="1366" height="768" alt="Visual Director Workflow and Traces - 1" src="https://github.com/user-attachments/assets/5a5f61c4-1722-4c2c-bf69-130b2077b10a" />
<img width="1366" height="767" alt="Visual Director Workflow and Traces - 2" src="https://github.com/user-attachments/assets/6668caf9-545d-4ae0-875d-f95d124e2c79" />
<img width="1366" height="768" alt="Visual Director Workflow and Traces - 3" src="https://github.com/user-attachments/assets/935d40f5-954e-4f59-8eee-9dafcc164f6d" />
<img width="1366" height="768" alt="Visual Director Workflow and Traces - 4" src="https://github.com/user-attachments/assets/846cd1a8-9753-4205-85b4-36096d09a65c" />

### Cloud Shell Terminal — Visual Director Playground

<img width="1366" height="768" alt="Cloud Shell Terminal — Visual Director Playground - 1" src="https://github.com/user-attachments/assets/9034204b-39ad-43dc-b115-043a4c764df3" />
<img width="1366" height="768" alt="Cloud Shell Terminal — Visual Director Playground - 2" src="https://github.com/user-attachments/assets/1b321d31-3099-4d8e-a46f-d537417c1d88" />
<img width="1366" height="768" alt="Cloud Shell Terminal — Visual Director Playground - 3" src="https://github.com/user-attachments/assets/7a9fb2f8-4eb4-4cc0-b2e2-da424dba168d" />

### Project Source Code

<img width="1366" height="768" alt="Project Source Code - 1" src="https://github.com/user-attachments/assets/47fe7d97-0101-45aa-a205-5e2118d759a3" />
<img width="1366" height="768" alt="Project Source Code - 2" src="https://github.com/user-attachments/assets/fa0b1bc8-d5ef-41b3-8d0a-ab1dae475500" />
<img width="1366" height="768" alt="Project Source Code - 3" src="https://github.com/user-attachments/assets/ed96675b-3f52-466d-8150-d950d6b77ee0" />
<img width="1366" height="768" alt="Project Source Code - 4" src="https://github.com/user-attachments/assets/332930dd-8378-4482-a5b2-f3ea1274f761" />

### A2A Pitch Workflow & Execution Traces

**Human-in-the-loop concept — Approved**
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 1" src="https://github.com/user-attachments/assets/5e736cd3-fdd6-4ac6-9d83-076f28303621" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 2" src="https://github.com/user-attachments/assets/1680794d-e11d-43bf-8ff4-5cbd090e451c" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 3" src="https://github.com/user-attachments/assets/baaa2d07-c8b0-4e39-b4b7-d2c5b8b4364b" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 4" src="https://github.com/user-attachments/assets/43440d4d-0039-4503-aefb-fd3b24d74f25" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 5" src="https://github.com/user-attachments/assets/16813be4-60ab-4213-a7bd-3ff4486465d3" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 6" src="https://github.com/user-attachments/assets/c5f44b4c-a6e5-4e85-962e-3deaa75d557f" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 7" src="https://github.com/user-attachments/assets/ba13d570-7a33-4476-a9ab-69f4829ed169" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 8" src="https://github.com/user-attachments/assets/6ff18162-f526-44d4-8cb9-69b162c0bfcc" />

**Human-in-the-loop concept — Denied**
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 9" src="https://github.com/user-attachments/assets/7f457513-1302-44ac-839e-4eeb0dc73c32" />
<img width="1366" height="816" alt="A2A Pitch Workflow and Execution Traces - 10" src="https://github.com/user-attachments/assets/52082d47-767e-433a-923c-dce22b025a64" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 11" src="https://github.com/user-attachments/assets/af8a9045-a047-4b25-bb8f-6f95d0485d50" />
<img width="1366" height="768" alt="A2A Pitch Workflow and Execution Traces - 12" src="https://github.com/user-attachments/assets/c55a804c-6930-401a-bea6-1dc5745cdde0" />

### Cloud Shell CLI Execution

<img width="1366" height="768" alt="Cloud Shell CLI Execution - 1" src="https://github.com/user-attachments/assets/ba5429ac-bc8d-4224-beeb-f9d00b02ae6f" />
<img width="1366" height="768" alt="Cloud Shell CLI Execution - 2" src="https://github.com/user-attachments/assets/a31a4bee-35c0-4ec5-960c-1bffb2dedd8d" />
<img width="1366" height="768" alt="Cloud Shell CLI Execution - 3" src="https://github.com/user-attachments/assets/89850c36-27b5-4e16-b195-70e1fdb36a4c" />
<img width="1366" height="768" alt="Cloud Shell CLI Execution - 4" src="https://github.com/user-attachments/assets/4efe12f2-4f24-4dae-a9a3-36cc93811dd6" />

### Cloud Storage Key Visual Artifacts

<img width="1366" height="768" alt="Cloud Storage Key Visual Artifacts - 1" src="https://github.com/user-attachments/assets/f134a5b2-8f5f-4ce8-9a4a-7fc4688491ce" />
<img width="1366" height="768" alt="Cloud Storage Key Visual Artifacts - 2" src="https://github.com/user-attachments/assets/c384410d-d8dc-4905-ab7d-2b93d13df637" />
<img width="1366" height="768" alt="Cloud Storage Key Visual Artifacts - 3" src="https://github.com/user-attachments/assets/8f2006dd-96ea-4c0a-8f3e-82c19662d175" />
<img width="1366" height="768" alt="Cloud Storage Key Visual Artifacts - 4" src="https://github.com/user-attachments/assets/06d9a577-2d34-4393-a546-c56f7d1b5df0" />
<img width="1366" height="768" alt="Cloud Storage Key Visual Artifacts - 5" src="https://github.com/user-attachments/assets/f38e4ebb-7abd-40c2-832e-07aff98bf88e" />

### BigQuery — Execution

<img width="1366" height="768" alt="BigQuery — 1" src="https://github.com/user-attachments/assets/ddbfc59b-d8e4-445d-98ab-e402f6aa2982" />
<img width="1366" height="768" alt="BigQuery — 2" src="https://github.com/user-attachments/assets/e1515cd7-703c-4733-bcdd-095b9cdb56a1" />
<img width="1366" height="768" alt="BigQuery — 3" src="https://github.com/user-attachments/assets/01718271-7115-41c2-b40b-f73e44054a00" />
<img width="1366" height="768" alt="BigQuery — 4" src="https://github.com/user-attachments/assets/d71380d3-7237-493b-8c7b-fe5d159cae78" />
<img width="1366" height="768" alt="BigQuery — 5" src="https://github.com/user-attachments/assets/20b50f4f-fe8c-4464-8fe8-aa780d9ef5ae" />
<img width="1366" height="768" alt="BigQuery — 6" src="https://github.com/user-attachments/assets/171d19b4-f625-40e0-9477-b69738d54465" />
<img width="1366" height="768" alt="BigQuery — 7" src="https://github.com/user-attachments/assets/5b4b1cd6-78c1-462c-9841-a9bd03d2c1e4" />
<img width="1366" height="768" alt="BigQuery — 8" src="https://github.com/user-attachments/assets/b7da6b44-da9e-4154-ab34-b53e79850713" />

### Cloud Run — Service Details & Observability

<img width="1366" height="813" alt="Cloud Run — 1" src="https://github.com/user-attachments/assets/cac7b12a-4d3a-4629-a35f-abfeb026a65a" />
<img width="1366" height="768" alt="Cloud Run — 2" src="https://github.com/user-attachments/assets/ff6fdfb6-ddbb-4742-b602-1211d2c7b402" />
<img width="1366" height="768" alt="Cloud Run — 3" src="https://github.com/user-attachments/assets/20db0476-bae7-4e2c-ad20-e0dd3f3c1797" />
<img width="1366" height="768" alt="Cloud Run — 4" src="https://github.com/user-attachments/assets/0356ea0b-7839-4461-ac4f-9927128359b0" />
<img width="1366" height="768" alt="Cloud Run — 5" src="https://github.com/user-attachments/assets/382abe65-6064-496a-80dc-1402f4f3bdee" />
<img width="1366" height="768" alt="Cloud Run — 6" src="https://github.com/user-attachments/assets/bab2982e-14db-4506-9f8b-33f300bf8e51" />
<img width="1366" height="768" alt="Cloud Run — 7" src="https://github.com/user-attachments/assets/6e88f664-a5f8-441c-b5a6-242bc24de024" />

### Logs Explorer

<img width="1366" height="768" alt="Logs Explorer" src="https://github.com/user-attachments/assets/6b044eb5-4353-4a8e-817d-b813589eec66" />

---

## Generative AI Capabilities & Integration

### Deterministic ADK Graph Workflow & Agent Skills

- Orchestrates multi-step pitch ideation and user-approval gates in `pitch-generator`, while packaging reusable brand guidelines as an on-demand Agent Skill (`skills/brand-guidelines`) inside `visual-director`.

### Authenticated Agent2Agent (A2A) Protocol on Cloud Run

- Exposes `visual-director` as a private Cloud Run A2A node and connects it seamlessly to `pitch-generator` via ID-token authenticated remote calls.

### Multimodal Image Generation & BigQuery `AI.SCORE`

- Combines Gemini image rendering (`key_visual.png` saved to Cloud Storage) with zero-copy BigQuery `ObjectRef` and `AI.SCORE` SQL evaluation to score brand fit automatically.

---

## AI-Assisted Development

AI tools can support the development and exploration of modern generative AI applications by helping explain unfamiliar code, investigate implementation issues, understand agent architectures, and improve technical documentation.

During the development and learning process for `Agentic Pitch Generator`, AI assistance was used to support activities such as:

- Exploring Google ADK graph workflows, Agent2Agent (A2A) service wiring, and packaged Agent Skills (`brand-guidelines`).
- Testing Cloud Run private service invocation, key visual generation, and BigQuery `ObjectRef`/`AI.SCORE` queries.
- Structuring repository documentation, `.gitignore` rules, and contribution guides.

AI-generated suggestions and code should be reviewed critically, verified against the actual implementation, and tested before being adopted.

---

## Google Skills Challenge Lab Reference

This project was developed alongside hands-on Google Cloud learning lab modules.

### Challenge Lab

**Build an Agentic Pitch generator**

[Open the Google Skills lab](https://explore.qwiklabs.com/focuses/115473/materials)

### Learning Context

The repository serves as a personal source-code project associated with this learning experience.

It provides a place to explore and document:
- Orchestrating multiple ADK agents with a deterministic graph workflow.
- Packaging brand guidelines as a reusable Agent Skill (`skills/brand-guidelines`) that loads only when needed.
- Equipping an agent with a Gemini image generation tool that saves outputs as artifacts.
- Exposing an agent as a private Cloud Run A2A service and calling it as a remote node.
- Scoring generated key visuals for brand fit in BigQuery with `ObjectRef` and `AI.SCORE`.

For official learning objectives, instructions, and environment setup requirements, refer to the lab link provided above.

---

## Future Enhancements

The following ideas could be considered for future versions of **Agentic Pitch Generator**:

- **Automated Regeneration Loop:** Automatically trigger a `visual-director` revision pass if BigQuery's `AI.SCORE` falls below a target brand-compliance threshold.
- **Multi-Format Social Asset Packs:** Extend `visual-director` to generate aspect-ratio variants (LinkedIn banner, Instagram square, presentation slide) in a single A2A workflow.
- **End-to-End Automated Test Suite:** Expand `tests/` in both `pitch-generator` and `visual-director` with mocked A2A contract and artifact verification tests.
- **Full Terraform Provisioning:** Automate Cloud Run, Cloud Storage, IAM Invoker bindings, and BigQuery object table setup via `deployment/terraform/`.

> [!IMPORTANT]
> These are potential improvements, not claims that the features are already fully implemented.

---

## Resources

[![Google ADK](https://img.shields.io/badge/Google%20ADK-Documentation-4285F4?logo=google)](https://adk.dev/)
[![A2A Protocol](https://img.shields.io/badge/A2A%20Protocol-Documentation-4285F4?logo=google)](https://a2a-protocol.org/)
[![Cloud Run](https://img.shields.io/badge/Cloud%20Run-Documentation-4285F4?logo=googlecloud)](https://cloud.google.com/run/docs)
[![BigQuery AI](https://img.shields.io/badge/BigQuery%20AI-Documentation-4285F4?logo=googlecloud)](https://cloud.google.com/bigquery/docs/generative-ai-overview)
[![Gemini](https://img.shields.io/badge/Gemini-Documentation-8E75B2?logo=google)](https://ai.google.dev/gemini-api/docs)
[![Cloud Storage](https://img.shields.io/badge/Cloud%20Storage-Documentation-4285F4?logo=googlecloud)](https://cloud.google.com/storage/docs)
[![Python](https://img.shields.io/badge/Python-Documentation-3776AB?logo=python)](https://docs.python.org/3/)
[![uv](https://img.shields.io/badge/uv-Documentation-DE5FE9?logo=astral&logoColor=white)](https://docs.astral.sh/uv/)
[![Git](https://img.shields.io/badge/Git-Documentation-F05032?logo=git&logoColor=white)](https://git-scm.com/doc)
[![GitHub](https://img.shields.io/badge/GitHub-Documentation-181717?logo=github)](https://docs.github.com/)

---

## Disclaimer

**Agentic Pitch Generator** is a learning and demonstration project associated with Google Cloud training.

The project utilizes third-party technologies and services, including Google Cloud Run, Vertex AI, Gemini, BigQuery, Cloud Storage, and Python packages. The availability, functionality, pricing, and policies of external cloud services are subject to their respective providers' terms.

Access to Qwiklabs / Google Cloud lab environments and temporary GCP projects expires after completion or quota exhaustion. A completed lab does not imply permanent public availability of the deployed Cloud Run service.

This repository is intended for educational and demonstration purposes. Do not commit API keys, access tokens, service-account credentials, `.env` files, or private configuration files to source control.

---

## Contributing

Contributions are welcome! If you would like to improve **Agentic Pitch Generator**, fix a bug, add tests, or improve the documentation, please review the following guidelines:

- [Contributing Guide](./CONTRIBUTING.md)
- [Code of Conduct](./CODE_OF_CONDUCT.md)
- [Security Policy](./SECURITY.md)

Please ensure that contributions are focused, documented, and tested where appropriate. Never include secrets or private configuration in issues, commits, or Pull Requests.

---

## License

This project is licensed under the **Apache License 2.0**.

See the [LICENSE](./LICENSE) file for details.

---

## Author

[**Sahil Sharma**](https://github.com/sahil-me)

Thank you for exploring **Agentic Pitch Generator**! 

If you find the project useful, consider giving the repository a ⭐ to show your support.
