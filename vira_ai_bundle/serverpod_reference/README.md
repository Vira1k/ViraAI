# Serverpod integration reference

Your existing `vira_ai_server` and `vira_ai_client` should remain untouched. This ZIP does **not** replace them or claim Serverpod endpoint integration. The Flutter prototype calls Ollama directly over HTTP and stores local entries using shared_preferences. To integrate Serverpod later, create endpoints for authenticated memories, notes, tasks, and document metadata, regenerate the Serverpod client, and replace local repository calls. Do not place secrets in Flutter code.
