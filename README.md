# VIRA AI

**Your Voice. Your Memory. Your AI.**

VIRA AI is a local-first personal AI assistant prototype built with Flutter, Serverpod, PostgreSQL and Ollama. It combines conversational AI with user-specific memory and a voice interface.

## What the project demonstrates

- AI chat powered by the local Qwen 2.5 3B model.
- Smart Memory: explicit remember requests and selected personal facts are saved in PostgreSQL, deduplicated and supplied as context in future conversations.
- Serverpod authentication with email and anonymous identity providers configured. Anonymous sign-in is intended for convenient judge access without an email OTP.
- Voice interface with speech recognition and optional local Kokoro neural text-to-speech.
- Flutter dashboard, assistant modes and memory management.

AI chat and memory recall were demonstrated locally. Anonymous sign-in and voice features require separate end-to-end verification. The dashboard also lists planned modules; not every listed module is implemented. Voice biometric authentication is not implemented.

## Architecture

```mermaid
flowchart LR
    U[User] --> F[Flutter app]
    F --> S[Serverpod API]
    S --> A[Authentication]
    S --> P[(PostgreSQL)]
    S --> O[Ollama / Qwen 2.5]
    F --> V[Optional local voice service]
```

## Repository structure

| Directory | Purpose |
| --- | --- |
| vira_ai_flutter | Flutter application |
| vira_ai_server | Serverpod backend, AI endpoint, authentication and database migrations |
| vira_ai_client | Generated Dart API client |
| vira_ai_flutter/voice_backend | Optional Python voice service |

## Run locally

Prerequisites: Flutter SDK compatible with the project, Dart, Serverpod CLI (project uses Serverpod 4.2.0), Docker and Ollama. Use a current compatible SDK and follow the package constraints in the pubspec files.

Clone this repository:

```sh
git clone https://github.com/Vira1k/ViraAI.git
cd ViraAI
```

Pull the local AI model and ensure Ollama is running:

```sh
ollama pull qwen2.5:3b
```

In a separate terminal, configure Serverpod's ignored local `vira_ai_server/config/passwords.yaml` with development database credentials matching your own Docker Compose configuration and the required JWT secrets for Serverpod 4.2. Generate fresh secrets rather than copying another user's credentials. See [Serverpod documentation](https://docs.serverpod.dev/).

```sh
cd vira_ai_server
dart pub get
docker compose up -d postgres
serverpod generate
dart run bin/main.dart --apply-migrations
```

In a new terminal, from the repository root:

```sh
cd vira_ai_flutter
flutter pub get
flutter run -d edge --dart-define=SERVER_URL=http://localhost:8080/
```

Use Chrome instead of Edge if appropriate for your system. The API runs on port 8080; Serverpod's web server uses port 8082.

The optional neural voice backend needs Python dependencies from `voice_backend/requirements.txt`, compatible Kokoro model and voice files, and a running local service on port 8765. Model weights and virtual environments are excluded from Git. Browser microphone access also needs permission. Text chat does not require the voice service.

## Demo walkthrough

1. Open the app and sign in. Try the anonymous sign-in option where available.
2. Send: "Hello Vira, introduce yourself."
3. Send: "Remember that my favorite language is Python."
4. Ask: "What is my favorite language?"
5. Open Personal Memory to view stored facts.
6. Try voice mode if the microphone and voice service are configured.

## Privacy and limitations

The inference model runs locally and memory queries are scoped to the authenticated user's identifier. This is a hackathon prototype, not a production security guarantee. Avoid entering sensitive personal data. Use fresh database credentials, bind development services to loopback, configure rate limits and secure authentication before exposing the app publicly. The repository is not a hosted live demo: localhost services must run on the evaluator's own machine. Production hosting and biometric voice authentication are future work.

## Future Roadmap

The following capabilities are planned improvements, not claims about the current MVP.

| Phase | Planned improvements |
| --- | --- |
| Phase 1 — Reliability and security | Verify guest and email sign-in, finish end-to-end voice testing, improve error handling, rotate development credentials, add rate limits, automated tests and a reproducible deployment setup. |
| Phase 2 — Advanced voice | Wake-word activation, continuous conversation, interruption handling, multilingual speech (English, Hindi and Hinglish), and optional voice biometric verification with liveness checks and a secure fallback. |
| Phase 3 — Intelligent memory | Semantic memory search using embeddings, retrieval-augmented generation (RAG) over personal documents, memory editing and deletion, and user-controlled retention. |
| Phase 4 — Personal productivity | Reminders, calendar integration, task planning, document summarization, OCR and image understanding, with explicit confirmation for sensitive actions. |
| Phase 5 — Local-first AI platform | Faster inference, configurable local and optional cloud models, mobile and desktop optimization, encrypted synchronization, and a privacy-conscious hosted demo. |

**Long-term vision:** Build VIRA into a proactive, multilingual personal AI assistant that understands user context, supports daily workflows and keeps users in control of their data.

## Author

Vishal Kumar Singh — [GitHub](https://github.com/Vira1k)
