# PromptQuest Ultimate

An experimental React/FastAPI educational lab for exploring AI concepts, with simulations, optional local Ollama, learner progression, and a term-frequency retrieval demonstration. The source has routes for fourteen worlds; this does not certify all worlds as fully tested or classroom-ready.

## Local development only

**Do not put this application on the public internet or use real student data.** The backend shares a default learner (including prompt history, XP, and mistakes), an in-memory retrieval index, and unauthenticated leaderboard/analytics/reset endpoints. There is no authenticated multi-user isolation, input/resource-limiting policy, or production-grade deployment. Generated UI code is experimental; do not run untrusted generated code. The old tracked SQLite file and log are not used by the new launcher; review their contents privately before any publication decision. Do not use the old tracked database as a data source.

Use Python 3.10+ and a Node.js version supported by Vite 7 (Node 20.19+ or 22.12+). From the repository root:

```sh
python3 -m venv backend/venv
backend/venv/bin/pip install -r backend/requirements.txt
(cd frontend && npm ci)
bash run.sh
```

Open http://127.0.0.1:5173 and check the backend at http://127.0.0.1:8000/health. Both bind to loopback; ports must be free. The launcher does not start, stop or download Ollama, or kill unrelated processes. It starts the services and cleans up only its own children when stopped. For optional local generation, start and configure Ollama independently. No paid APIs or model downloads are needed for the retrieval-only tests.

```sh
(cd backend && python -m unittest discover -s tests -v)
bash -n run.sh
```

The RAG lab uses in-memory term-frequency counters and cosine similarity (not ChromaDB or neural embeddings); scores represent similarity, not confidence. It returns no results when no terms overlap. PDF processing remains experimental and should only use synthetic test documents. The database default is a new local ignored SQLite file. The full app requires backend deployment and is not a static GitHub Pages application. No public deployment is verified.

## Scope and roadmap

World simulations include pattern recognition, prediction, tokenization, transformer/attention examples, embeddings, context, prompt engineering, hallucinations, training, retrieval, architecture, generated UI and personal AI. To move beyond a local sandbox: add authenticated learner isolation, permission checks and bounded input/compute; validate WebSocket origins and isolate state; replace untrusted generated code execution; verify educational outcomes and complete end-to-end tests. No institutional approval, deployment scale, or student adoption is claimed here.
