# Nishant Katoch — Personal Portfolio & Nishant AI Assistant

Personal portfolio showcasing my background, skills, experience, projects, achievements, and journey in AI and software development.

A responsive personal developer & AI engineering portfolio for **Nishant Katoch**, featuring a theatrical emerald-velvet curtain opening with butterfly burst, a custom orbiting diamond cursor, glassy 3D About Me showcase, horizontal Academic Journey timeline, 3D Project Showcase carousel (**HireMate** & **Campus Care AI**), animated **WORKS** orbital wheel with 9 verified certifications, **Leadership & Sports**, video emblem contact section, and the integrated **Nishant AI (Text + Voice)** assistant.

---

## Features

- **Opening Curtain & Butterflies:** Split emerald velvet stage curtain with champagne-gold typography (`NISHANT KATOCH / PORTFOLIO`) and a 22-butterfly burst on open.
- **Custom Cursor & Click Effects:** Clean orbiting diamond cursor (`mix-blend-mode: difference`) with sparkle trail and interactive butterfly bursts on click (desktop only).
- **About Me:** Metallic gradient heading, 4 local photorealistic 3D glass corner icons (`assets/moon.png`, `lego.png`, `smiley.png`, `cursor.png`), and scroll-driven character-by-character bio reveal.
- **Academic Journey:** Horizontal pin-scroll timeline covering B.Tech CSE (AI & DS) at RGGEC Kangra (HPTU) including **HireMate** and **Campus Care AI**, plus Senior Secondary (Class XII, 84%, 4-year IT/ITeS).
- **Project Showcase:** 3D perspective carousel featuring **HireMate** (CodeForge 2.0 Hackathon, CHAITANYA 2k26, HPTU) and **Campus Care AI** (RGGEC Kangra Tech Fest).
- **Works & Certifications:** Smooth always-upright animated orbital circle + filterable/searchable grid of **9 verified certifications**.
- **Leadership & Sports:** Volunteer Certificate (Institute Level Smart Hackathon, RGGEC), Voluntary Blood Donor (Certificate of Honour), and District-Level U-19 Basketball.
- **Contact & Social Links:** Email, Copy Email, GitHub, LinkedIn, Instagram, and looping video emblem (`emblem.mp4`).
- **Nishant AI (Text + Voice Assistant):** Floating bottom-right dark glassmorphic chatbot powered by `ai_server.py`:
  - OpenAI **Responses API** SSE streaming chat (with verified local knowledge-base fallback when no API key is configured).
  - OpenAI **Realtime API** WebRTC ephemeral voice session (with graceful Web Speech API fallback).
  - Strict input validation, per-IP rate limiting, and sensitive file blocking (`403`).

---

## Project Structure

```text
nishant-katoch-portfolio/
├── backend/
│   ├── ai_server.py            # Python 3 stdlib backend & OpenAI proxy
│   ├── nishant-profile.json    # Structured verified AI knowledge base
│   └── requirements.txt        # Python dependency note (stdlib only)
├── frontend/
│   ├── assets/                 # Images, icons, and media assets
│   └── index.html              # Complete frontend portfolio + Nishant AI UI
├── scripts/
│   └── server.ps1              # Optional PowerShell static server
├── .env.example                # Environment variable template
├── .gitignore                  # Protects secrets (.env.local) on GitHub
├── package.json                # Project metadata & run scripts
└── README.md                   # Documentation
```

---

## Run Locally

No `npm install` or `pip install` needed — **Python 3** is all that's required.

> **Note:** `http://localhost:8080/` only works **after** you clone this repository and start the server on your own machine. GitHub does not run Python servers from a repository page.

```bash
git clone https://github.com/nishantkatoch06/nishantkatoch-portfolio.git
cd nishantkatoch-portfolio
python backend/ai_server.py
```

Or with npm scripts:

```bash
npm start
```

It will automatically open [http://localhost:8080/](http://localhost:8080/) in your browser (or click the link once the server is running).

---

## Configure Live OpenAI (Optional)

1. Copy `.env.example` to `.env.local`.
2. Add your API key (never commit `.env.local` to GitHub):

```env
OPENAI_API_KEY=sk-your-openai-api-key-here
OPENAI_CHAT_MODEL=gpt-4o-mini
OPENAI_REALTIME_MODEL=gpt-4o-realtime-preview
PORT=8080
```

3. Restart `python backend/ai_server.py`. Without a key, **Nishant AI** automatically runs in grounded **Verified KB** mode using `backend/nishant-profile.json`.

---

## Deploy on Render

This repository includes a [`render.yaml`](render.yaml) Blueprint:

1. Push to GitHub and create a **New Web Service** (or **Blueprint**) on [Render](https://render.com) connected to this repository.
2. Render will use:
   - **Build Command:** `pip install -r backend/requirements.txt`
   - **Start Command:** `python backend/ai_server.py`
   - **Health Check Path:** `/api/health`
3. (Optional) Add `OPENAI_API_KEY` in Render's **Environment** settings for live OpenAI chat & voice.

---

## Public Links

- **Email:** [nishantkatoch006@gmail.com](mailto:nishantkatoch006@gmail.com)
- **GitHub:** [github.com/nishantkatoch06](https://github.com/nishantkatoch06)
- **LinkedIn:** [linkedin.com/in/nishant-katoch-a25ab03bb](https://www.linkedin.com/in/nishant-katoch-a25ab03bb)
- **Instagram:** [@nishant_katoch__](https://www.instagram.com/nishant_katoch__?dmpr=MWFzNnZ5cG95d243cQ==)
