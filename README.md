# Zoya AI — Free Hybrid Starter

A small, self-hostable starter for Windows 10, 8 GB RAM and Intel integrated graphics.

## What this starter does

- Provides a mobile-friendly chat interface that can be hosted as a static site on Cloudflare Pages.
- Connects to Ollama running on your Windows laptop.
- Keeps chat history in the browser's local storage.
- Includes a browser speech-input button where supported.
- Includes a basic PWA manifest and service worker for installability.

## Honest limits

- This is a starter project, not a finished autonomous agent.
- Local AI works only while your laptop is on and Ollama is running.
- The cloud-hosted website can load while the laptop is off, but it cannot generate answers without an available AI service.
- Browser local storage is per browser/device. It is not cloud-synced memory.
- Free cloud providers impose quotas. There is no guaranteed free, unlimited, always-on AI inference.
- The included model recommendation is deliberately small for 8 GB RAM. Performance will vary.

## 1. Install Ollama on Windows 10

1. Download Ollama: https://ollama.com/download/windows
2. Install and open it.
3. Open Command Prompt and run:

   ```bat
   ollama pull qwen2.5:1.5b
   ollama run qwen2.5:1.5b
   ```

4. Wait for the model to download. You can type a test question. Type `/bye` to exit.

This small model is a starting point, not a guarantee of fast performance. Close memory-heavy apps before running it. Do not start with large 7B/8B models on this machine.

## 2. Run Zoya locally

1. Install Node.js LTS: https://nodejs.org/
2. Extract this ZIP.
3. Double-click `start-zoya.bat`.
4. Open the local address printed in the terminal (normally http://localhost:5173).

If the app says it cannot connect to Ollama, make sure the Ollama app is running and the model has finished downloading.

## 3. Host the website free on Cloudflare Pages

This hosts the static interface only. It does not host the model.

1. Create a free Cloudflare account: https://dash.cloudflare.com/
2. Install Git: https://git-scm.com/download/win
3. Create a GitHub repository and upload this project, or use Wrangler/Cloudflare Pages direct upload.
4. In Cloudflare Pages, connect the repository.
5. Build command: `npm run build`
6. Build output directory: `dist`

The hosted website will still need a reachable Ollama endpoint to answer. Do not expose Ollama's port directly to the public internet.

## 4. Phone access

For a safe first test, use Zoya on the laptop itself. To use the local AI from your phone, the laptop must be on and both devices need a secure private network connection. Tailscale is one option: https://tailscale.com/download

Do not port-forward Ollama (port 11434) on your router. Do not publish an unauthenticated AI endpoint.

## 5. What is not included yet

The following require a later development step:
- Secure cloud login and cross-device memory sync.
- Cloud inference fallback with a provider that offers a free quota.
- Always-on scheduled jobs.
- Full desktop control and autonomous browser operation.
- 3D avatar and natural real-time voice.

These should be added with authentication, explicit permissions and confirmation before destructive or financial actions.

## Troubleshooting

### "Failed to fetch" / connection error
- Confirm Ollama is running.
- In Command Prompt, try `ollama list`.
- Confirm the model name shown in the app matches the installed model.
- If using the hosted site, browser security/CORS may prevent direct access to local Ollama. Use the local app first; a secure private-network gateway is a later step.

### Laptop becomes slow
- Close Chrome tabs and other heavy programs.
- Use the small `qwen2.5:1.5b` model.
- Stop Ollama when not needed.
- Do not run several models simultaneously.

## Privacy and safety

Your conversations are stored in this browser's local storage. Anyone with access to your Windows account/browser profile may be able to view them. Avoid entering passwords, bank details, API keys or other secrets. The assistant should only interact with systems and networks you own or are authorized to test.
