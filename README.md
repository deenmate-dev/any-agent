<div align="center">

<img src="docs/readme/icon-anyagent.svg" alt="Any Agent app icon" width="112">

# Any Agent

*A full coding environment, light enough to carry in your pocket.*

**An AI coding workspace for Android: Antigravity, Claude Code, OpenCode, Codex and DeepSeek Harness agents, a real Linux terminal, a code editor and a browser the agent can control — all in one app, with the Linux environment preloaded inside the app itself.**

[![Android](https://img.shields.io/badge/Android-7.0%2B-3DDC84?style=flat-square&logo=android&logoColor=white)](https://developer.android.com)
[![Kotlin](https://img.shields.io/badge/Kotlin-Jetpack%20Compose-7F52FF?style=flat-square&logo=kotlin&logoColor=white)](https://developer.android.com/jetpack/compose)
[![Go](https://img.shields.io/badge/Bridge-Go-00ADD8?style=flat-square&logo=go&logoColor=white)](https://go.dev)

[Download](#download) · [Features](#features) · [Builds](#builds) · [Privacy](#privacy)

<img src="docs/readme/hero-anyagent.webp" alt="Any Agent — AI coding agent for Android" width="100%">

</div>

---

## What is Any Agent?

Any Agent puts a complete development environment on your phone or tablet:

- **Five coding agents** in one chat interface — Antigravity, Claude Code, OpenCode, Codex and DeepSeek Harness — each connected with your own account or API key, or run on your own server or PC.
- **A real Linux environment delivered by Google Play** (the core environment downloads once at setup; each agent's binary and the dev tools download separately, only when first used — never ~1 GB all at once), with `pkg`/`apt`, Python, Node.js, Git, Go and a full terminal.
- **A code editor with Git**, a built-in browser the agents can drive, voice control with Jarvis, background tasks and routines, and optional phone automation through Accessibility, ADB, Shizuku or root on devices that support it.

No PC is required, but everything also works the other way around: **Connect to PC** and **Server mode** let the same chats run on your computer or your own VPS while you control them from the phone.

---

## Features

### 🤖 Coding agents

| Agent | What it is |
|---|---|
| **Antigravity** | Google's `agy` CLI on your Google plan: live quota, security presets and cloud agents. |
| **Claude Code** | Anthropic's `claude` CLI: your Claude plan or Console account, or OpenRouter, Kimi, DeepSeek and GLM with your own key. |
| **OpenCode** | The open-source agent: 200+ providers, local models with Ollama or LM Studio, and free models with no account. |
| **Codex** | OpenAI's `codex` CLI with your ChatGPT account: plan mode, `/review` and queued messages. |
| **DeepSeek Harness** | DeepSeek's `dsh`: 24 built-in providers or your own OpenAI, Anthropic or Gemini endpoint. |

All agents share one chat UI: streaming replies, tool cards with diffs, approvals, plan mode, sub-agents, images, cost/token stats and slash commands. **Bring your own models** — use other providers, local models and free models with your own keys. **On-device models** also run offline on the phone's GPU.

### 🛠️ Build, run and preview on the phone

- **Linux terminal** — Termux packages with `pkg`, Python, Node, Git and Go. No root and no proot required; the environment is extracted from the rootfs preloaded in the app.
- **Code editor and Git** — touch-friendly editor, diffs, commit, pull and push, plus GitHub sign-in.
- **Browser** — preview your site, let the agent click around, or drive it with Playwright/Puppeteer.
- **Build Android apps** — Kotlin/Compose, Flutter and React Native, built on the phone.
- **Ubuntu chroot** — on rooted phones, a real Ubuntu with `apt`, `glibc` and passwordless `sudo` for agents at full speed.
- **Linux desktop** — XFCE or LXQt and Linux GUI apps through Termux:X11 companions.
- **Checkpoints** — a hidden copy of the project before every message, to undo what an agent did.

### 🧰 Tools for your agents

- **Built-in MCP servers** — one tap gives every agent the browser, terminal, phone, notes, themes and more.
- **Plugins and skills** — add tools and know-how to the agents, from a ZIP or a GitHub repository, with a details page that shows permissions before installing.
- **Mini apps** — small apps that run like real Android apps, signed packages with their own permission prompts.
- **Android automation** — agents can tap, type and read the phone screen, or use apps on a hidden virtual screen (optional, user-enabled).
- **Network Interceptor** — see, edit and replay what apps on your phone send, and let agents read the traffic (VPN or root capture, user-enabled).
- **Phone access modes** — ADB (wireless debugging), Shizuku, or root shell for app install/uninstall and device commands, chosen by the user in ADB Connect.

### 🎙️ Chat, voice and teams

- **Chat** — streaming replies, tool cards with diffs, approvals, plan mode, sub-agents and costs.
- **Jarvis** — use the whole app by voice, including hands-free wake-word listening and long tasks with the screen off.
- **Teams** — AI members with roles, memory and their own agent, working like colleagues. Background routines run on schedule.
- **Global context and agent memory** — standing instructions and memory shared by every agent and chat.

### 📱 Your phone, your way

- **Themes** — light, dark and custom themes, with drawn wallpapers or your own picture.
- **Pets** — a floating buddy that shows which chats need you, even over other apps, with a Pet Store.
- **Floating chat** — chat and keep notes on top of any other app.
- **Home screen** — widgets for chats and scripts, any chat as an icon, and your files in other apps.
- **Private Space** — passwords, API keys and 2FA codes, encrypted with AES-256-GCM and Argon2id, out of reach of the agents.
- **Notes and files** — notes, to-dos and a file manager, also open to the agents.
- **Backups and data protection** — back up the environment, projects and chats, and guard against accidental data loss.
- **Languages** — community-made language packs can be downloaded and imported from Settings → Language.

### ☁️ Run the agents elsewhere

- **Connect to PC** — use the agents on your PC from the phone (Any Agent for PC is a separate project); the same chats on both devices.
- **Server mode** — run the bridge on your own VPS so agents keep working while the phone sleeps.
- **Cloud agents** — run Antigravity chats on a Google cloud machine.

---

## Download

Install Any Agent from [Google Play](https://play.google.com/store/apps/details?id=any.agents). That is the only public download channel: no installable build is posted in this repository (build outputs go to private draft releases for the maintainers, so nobody can sideload around Play).

- The Linux environment is delivered by Google Play as asset packs: the core environment downloads after install when you set it up (~200 MB), and each agent's binary downloads separately, only when you first use that agent — never all ~1 GB at once.
- Updating through Play keeps your projects, chats and settings.

### First launch

1. Install the app from Google Play.
2. In onboarding, choose **Full environment** under *Linux environment* — the core environment downloads from Google Play (Wi-Fi recommended; on mobile data Play asks for confirmation first).
3. Connect an agent: sign in with its own login (Antigravity, Claude, Codex), add a provider API key (OpenCode, DeepSeek, OpenRouter…), use a local model, or pick **Use a server or PC** / **Skip for now**.

### Requirements

- Android 7.0+ (API 24), 64-bit ARM (`arm64`) phone or tablet for the local Linux environment.
- Free storage for the extracted environment: the core is a few hundred MB, each agent/tool pack adds its own downloaded size (the installer checks space before extracting).

---

## Builds

The source code lives in a private repository. Builds run from this public repo's
[Actions](https://github.com/deenmate-dev/any-agent/actions) workflows (public = unlimited
Actions minutes), which check the source out privately and build it — but nothing installable
is published here. Every build output (AAB, APK, test archives) is uploaded as an asset of a
**private draft release** in the source repository, for the maintainers only; users install
from Google Play.

**Actions → Play Release (final AAB) → Run workflow** — the signed AAB for the Play Console
lands in that private draft release. **Actions → Test APK (full preload, direct install) →
Run workflow** — a separate direct-install test APK with the full environment inside, for
testing on a phone without Play delivery.

---

## How it works

```
┌──────────────────────────────────────────────────────────────────────────┐
│                           Any Agent Android app                          │
│          Compose UI · terminal · editor · browser · agents · voice       │
└───────────────────────┬──────────────────────────────────┬───────────────┘
                        │ HTTP / WebSocket (localhost)     │ HTTP / WS
┌───────────────────────┴──────────────────┐   ┌───────────┴──────────────┐
│              agy_ide_bridge (Go)          │   │   Antigravity hub        │
│      Git · files · agents · plugins       ├──►│      agy --hub           │
│       starts and supervises agents        │   └─────────────┬────────────┘
└───────┬──────────────────┬───────────────┬┘                 │
        │ stream-json      │ HTTP + SSE    │                  JSON-RPC
┌───────┴────────┐ ┌───────┴───────┐ ┌─────┴──────┐   ┌───────┴───────────┐
│  Claude Code   │ │   OpenCode    │ │   Codex    │   │  DeepSeek Harness │
└────────────────┘ └───────────────┘ └────────────┘   └───────────────────┘

Linux prefix (extracted on-device from the preloaded rootfs):
  ~/.anyagent, ~/projects, ~/.shortcuts …  ·  pkg/apt packages live here
```

The app talks to a local Go server (the bridge) on localhost, which starts the agents and relays their work into the chat UI. With **Server mode** or **Connect to PC**, the same bridge runs on your own machine instead, and the phone connects to it.

---

## Privacy

Any Agent is local-first:

- Chats, files, projects and the Linux environment live in the app's private storage on your device.
- The app contains **no ads and no third-party analytics or tracking SDKs**.
- Providers and services receive your prompts, code, files or audio **only when you connect and use them** (for example an AI provider you signed in to, GitHub, your own server/PC, or Google speech services for voice features). Each provider's own terms and privacy policy then apply.
- API keys and sign-in tokens stay on the device and are sent only to the provider you configured.
- **Private Space** additionally encrypts secrets (passwords, API keys, 2FA codes) with AES-256-GCM under a key wrapped by Argon2id, and keeps fingerprint/PIN keys in the hardware-backed keystore.

You control what leaves the device: disconnect a provider, delete chats/files, or purge cached data from Settings at any time.

---

## Contributing

Issues and ideas are welcome — please open an issue first. The source is developed privately, so pull requests here cannot be merged; bug reports and suggestions from users are very valuable.

Please never commit keystores, passwords, tokens or personal data.

---

## Disclaimer

Any Agent is an independent project. It is not affiliated with, endorsed by or sponsored by Google, Anthropic, OpenAI, OpenCode, DeepSeek or any other AI provider. Antigravity, Claude, Claude Code, Codex, DeepSeek and other product names are trademarks of their owners and are used here only to say which tools the app works with.

Any Agent does not include these tools. You install each one from its official source and sign in with that tool's own login, and the app gives you an interface on top of it. Your use of each tool and account is covered by that provider's own terms, the same as when you use the tool from a terminal.

## License

Any Agent's own code in this repository is proprietary and all rights reserved — see [LICENSE](LICENSE) and [NOTICE](NOTICE). Developed and maintained by Mushfiqul Haque ([@deenmate-dev](https://github.com/deenmate-dev)). Third-party components keep their own licenses.

Copyright (C) 2026 Mushfiqul Haque (this repository)
