# VIRA AI

**Your Voice. Your Memory. Your AI.**

![Flutter](https://img.shields.io/badge/Flutter-Frontend-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-Backend%20%26%20Client-0175C2?logo=dart)
![Serverpod](https://img.shields.io/badge/Serverpod-4.2.0-6254C8)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Smart%20Memory-4169E1?logo=postgresql)
![Ollama](https://img.shields.io/badge/Ollama-Local%20AI-black)
![Groq](https://img.shields.io/badge/Groq-Cloud%20AI-F55036)
![Status](https://img.shields.io/badge/Status-Hackathon%20MVP-orange)

VIRA AI is a personal AI assistant hackathon MVP built with Flutter, Serverpod and PostgreSQL. It supports local inference through Ollama and an optional hosted AI mode through Groq. It combines conversational AI, user-scoped memory and an experimental voice interface.

## Live Demo

**[Launch VIRA AI on Serverpod Cloud](https://viraai.serverpod.space/)**

The public Flutter web application and Serverpod backend are deployed. Cloud text chat has been verified by the developer. Voice mode is under development and is not currently reliable on the hosted demo.

- [Cloud deployment source branch](https://github.com/Vira1k/ViraAI/tree/cloud-deployment)
- [Submitted deployment source revision](https://github.com/Vira1k/ViraAI/tree/1298b28482eed02965128d5dd7b5eb320026c9b9) (local deployment configuration may differ)
- The default `main` branch retains the local-first implementation; the cloud branch contains hosted AI integration and subsequent experimental fixes.

## Demo Video

[**Watch the VIRA AI Hackathon Demo**](./ViraAI_Silent_Hackathon_Demo.mp4)

The silent, captioned video showcases actual AI chat and Smart Memory screenshots and explains the Serverpod architecture. It is a presentation of the prototype, not a live screen recording.

## Problem Statement

Conventional AI assistants often depend on remote inference and lack durable, user-controlled personal context. VIRA AI explores an alternative that combines local model inference with authenticated, persistent memory and an accessible conversational interface.

## Proposed Solution

VIRA AI uses Serverpod to coordinate authentication, memory storage and requests to a locally hosted language model or a cloud AI provider. Flutter provides a cross-platform interface, and an optional Python voice service enables neural speech synthesis.

## Features and Implementation Status

| Feature | Status |
| --- | --- |
| Public Flutter web app and Serverpod backend | Deployed; text chat verified by developer |
| Cloud AI chat via Groq | Working in hosted demo |
| AI chat with Qwen 2.5 3B via Ollama | Demonstrated locally |
| Smart Memory saving and recall | Demonstrated locally |
| User-scoped PostgreSQL memory and deduplication | Implemented |
| Flutter dashboard and assistant modes | Implemented interface |
| Serverpod email and anonymous identity providers | Configured; end-to-end sign-in verification pending |
| Speech recognition and optional Kokoro neural TTS | Experimental; hosted voice not working reliably; Kokoro cloud hosting pending |
| Voice biometric authentication | Planned |
| Advanced assistant modules, RAG and automation | Planned or prototype interfaces |

The dashboard lists additional modules as part of the product vision; not all listed capabilities are functional in the current MVP.

## Architecture

```mermaid
flowchart LR
    U[User] --> F[Flutter application]
    F --> S[Serverpod API]
    S --> A[Authentication]
    S --> P[(PostgreSQL memory)]
    S --> O[Local Ollama / Qwen 2.5 3B]
    S --> G[Groq Cloud AI]
    F --> V[Optional Python voice service]
    V --> K[Kokoro neural TTS]
```

### How Smart Memory Works

1. The authenticated user sends a message to the Serverpod AI endpoint.
2. Explicit remember requests and selected personal facts are extracted.
3. New facts are deduplicated and saved in PostgreSQL against the authenticated user's identifier.
4. Stored memories are retrieved and included as factual context for the configured AI model.
5. The assistant returns a personalized response to the Flutter interface.

## Technology Stack

| Layer | Technology |
| --- | --- |
| Frontend | Flutter, Dart |
| Backend | Serverpod 4.2.0, Dart |
| API client | Generated Serverpod Dart client |
| Database | PostgreSQL |
| Local AI | Ollama, Qwen 2.5 3B |
| Hosted AI | Groq API, configurable model |
| Hosting | Serverpod Cloud |
| Authentication | Serverpod email and anonymous identity providers |
| Optional voice service | Python, FastAPI, Kokoro ONNX |
| Development infrastructure | Docker, Git, GitHub |

## Repository Structure

```text
ViraAI/
├── vira_ai_flutter/          # Flutter application
│   └── voice_backend/        # Optional Python voice service
├── vira_ai_server/           # Serverpod backend and migrations
├── vira_ai_client/           # Generated Dart API client
├── ViraAI_Silent_Hackathon_Demo.mp4
└── README.md
```

## Getting Started

### Prerequisites

- Flutter and Dart SDKs compatible with the repository's package constraints
- Serverpod CLI compatible with Serverpod 4.2.0
- Docker and Docker Compose
- Ollama
- Python (optional, for neural voice service)
- Edge or Chrome for the web prototype

### 1. Clone the repository

```sh
git clone https://github.com/Vira1k/ViraAI.git
cd ViraAI
```

### 2. Set up the local AI model

```sh
ollama pull qwen2.5:3b
```

Ensure Ollama is running on `http://127.0.0.1:11434`. The local implementation uses this address. The cloud deployment branch supports a server-side `GROQ_API_KEY` secret and optional `GROQ_MODEL` setting. Never commit API keys or expose them in the Flutter client.

### 3. Configure and run Serverpod

Create the ignored local `vira_ai_server/config/passwords.yaml` using the Serverpod 4.2 configuration format. Configure fresh database credentials in both Docker Compose and the local passwords file, and generate the required JWT secrets. Do not reuse credentials visible in repository history. See the [Serverpod documentation](https://docs.serverpod.dev/) for configuration details.

From the repository root:

```sh
cd vira_ai_server
dart pub get
docker compose up -d postgres
serverpod generate
dart run bin/main.dart --apply-migrations
```

Keep the server running.

### 4. Launch the Flutter application

In a separate terminal, from the repository root:

```sh
cd vira_ai_flutter
flutter pub get
flutter run -d edge --dart-define=SERVER_URL=http://localhost:8080/
```

Use `-d chrome` instead if appropriate for your system.

| Service | Default local address |
| --- | --- |
| Serverpod API | http://localhost:8080 |
| Serverpod web server | http://localhost:8082 |
| Ollama | http://localhost:11434 |
| Optional neural voice backend | http://localhost:8765 |

### 5. Optional neural voice setup

The voice service requires the Python dependencies listed in `vira_ai_flutter/voice_backend/requirements.txt`, compatible Kokoro model and voice files, and a running local service on port 8765. Model weights, private recordings and Python virtual environments are excluded from Git. Allow microphone access in the browser when testing voice input.

The text chat and memory demo can be tested without the optional voice backend. The complete voice setup has not been independently verified.

## Judge Demo Walkthrough

1. Open the [live demo](https://viraai.serverpod.space/) and sign in. Try anonymous sign-in where available.
2. Open AI Chat and send: `Hello Vira, introduce yourself.`
3. Send: `Remember that my favorite language is Python.`
4. Ask: `What is my favorite language?`
5. Open Personal Memory to inspect saved facts.
6. Voice mode is experimental; use text chat for the reliable hosted demonstration. Hosted memory and sign-in flows still require broader end-to-end verification.

## Privacy and Security

- Local mode uses Ollama. Hosted mode sends prompts and relevant saved memory context to the configured cloud AI provider; avoid sensitive information.
- Memory queries are scoped to the authenticated user's identifier.
- Private configuration files, model weights and voice recordings are intended to stay outside source control.
- This is a hackathon prototype, not a production security guarantee. Avoid entering sensitive data and do not expose development services to the public internet without additional safeguards.
- Development credentials previously committed to the repository must be rotated before deployment. Public hosting requires secure configuration, authentication verification, rate limiting and appropriate data protection. Basic in-process demo request limits exist on the cloud branch, not a production-grade abuse prevention system.

## Future Roadmap

The following capabilities are planned improvements, not claims about the current MVP.

| Phase | Planned improvements |
| --- | --- |
| **1 — Reliability and security** | Verify guest and email sign-in, complete voice testing, improve error handling, rotate credentials, introduce rate limits, automated tests and reproducible deployment. |
| **2 — Advanced voice AI** | Hey Vira wake-word activation, continuous conversations, interruption handling, English/Hindi/Hinglish support, optional voice biometric verification with liveness checks and secure fallback. |
| **3 — Intelligent memory** | Semantic memory search, vector embeddings, RAG over personal documents, memory editing and deletion, user-controlled retention. |
| **4 — Personal productivity** | Calendar integration, reminders, task planning, document summarization, OCR, image understanding and explicitly authorized automation. |
| **5 — Local-first AI platform** | Faster inference, configurable local and optional cloud models, mobile and desktop optimization, encrypted synchronization and a privacy-conscious hosted demo. |

### Long-Term Vision

Build VIRA into a proactive, multilingual personal AI assistant that understands user context, supports daily workflows and keeps users in control of their data.

## Current Limitations

- The public web app and cloud text chat are available. Voice input/output is not currently reliable in the hosted demo; browser playback fixes are in source but not verified in production.
- Local inference speed depends on the host computer and model.
- Anonymous login and voice features require further end-to-end testing.
- Voice biometric authentication and advanced assistant modules are future work.
- The demo video is a silent screenshot-based presentation rather than a live recording.

## Developer

**Vishal Kumar Singh**

[GitHub](https://github.com/Vira1k) | [ViraAI Repository](https://github.com/Vira1k/ViraAI)

---

**VIRA AI — Your Voice. Your Memory. Your AI.**
