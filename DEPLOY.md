# Hosting, Free Domain, Shareable URL & Google Search Guide

> **Honesty Note:** AETHERDORA cannot register a domain, deploy to a cloud provider, or submit itself to Google Search from an offline local build. The files below make **all three** quick and free for you to complete directly.

---

## Option 1 — Run Locally with Double-Click (`.bat`)
Double-click **[start-aetherdora.bat](start-aetherdora.bat)**:
- Starts the FastAPI backend (`aetherdora-api`).
- Waits for `/api/v1/health` to return `200`.
- Opens `http://127.0.0.1:8000` in your browser automatically.

---

## Option 2 — Instant Free Shareable HTTPS URL (No Account, No Credit Card)
Double-click **[share-aetherdora.bat](share-aetherdora.bat)** to get a free public `https://random-words.trycloudflare.com` URL via **Cloudflare Quick Tunnel**.

1. Install `cloudflared` once (free):
   ```powershell
   winget install --id Cloudflare.cloudflared
   ```
2. Double-click `share-aetherdora.bat`.
3. Copy the `https://*.trycloudflare.com` URL shown in the terminal and share it with anyone — it works in Google Chrome on desktop and mobile.
4. Close the windows to stop sharing immediately.

---

## Option 3 — Free Permanent Hosting & Free Domain (`*.onrender.com`)
Use **[render.yaml](render.yaml)** + **[Dockerfile](Dockerfile)** for a **24/7 free HTTPS domain** (`https://aetherdora.onrender.com`):

1. Push this `AETHERDORA` folder to a GitHub repository.
2. Go to [https://render.com](https://render.com) → **New** → **Blueprint** → select your repository.
3. Render automatically builds `Dockerfile`, generates a strong `AETHERDORA_JWT_SECRET_KEY`, and gives you a free permanent `https://<your-service>.onrender.com` URL.
4. *(Recommended for persistent accounts)* Attach a free PostgreSQL database and set `AETHERDORA_DATABASE_URL` to its connection string (SQLite files on free container plans reset on redeploy).
5. Also set `AETHERDORA_CORS_ORIGINS` to your exact `https://<your-service>.onrender.com` URL.

### Other Free Permanent Domain Options
- **Hugging Face Spaces (Docker):** Free `https://<user>-aetherdora.hf.space` URL (supports `Dockerfile`).
- **Koyeb (Hobby Free):** Free `*.koyeb.app` URL.
- **Custom free subdomain:** Connect a subdomain (e.g. `eu.org` or `duckdns.org`) to your Render service via CNAME.

---

## Option 4 — Add Your Live URL to Google Search
Once your site is live on a permanent HTTPS URL (e.g. `https://aetherdora.onrender.com`):

1. Open [Google Search Console](https://search.google.com/search-console).
2. Add your live URL using **URL prefix**.
3. Verify ownership (HTML tag or file).
4. Paste your homepage URL into **URL Inspection** → click **Request Indexing**.
5. *(Optional)* Submit `https://<your-url>/robots.txt`.

AETHERDORA already includes SEO `<meta>` tags, Open Graph tags, and a live `/robots.txt` endpoint.

---

## Security Checklist Before Public Sharing
- Always use a strong `AETHERDORA_JWT_SECRET_KEY` (32+ random characters). `share-aetherdora.bat` and `render.yaml` generate one automatically.
- Keep `AETHERDORA_ENVIRONMENT=production` and `AETHERDORA_COOKIE_SECURE=true` on public HTTPS URLs.
- Remember: **AI chat is disconnected until Phase 5**, so public visitors will see the honest `"AI provider not connected"` message.
- Keep your public instance updated as Phase 10 security hardening completes.
