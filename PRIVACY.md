# Privacy Policy — Any Agent

**Effective date:** December 14, 2026 · **App version:** 1.0.0

Any Agent is an AI coding workspace for Android: coding agents (Antigravity, Claude Code, OpenCode, Codex and
DeepSeek Harness), a Linux terminal and environment, a code editor, a browser and voice control — on your phone.

This policy explains what data the app handles, where it goes, and your choices. It applies to the app as published
on Google Play. Optional features that are turned off in the Play build (for example the Network Interceptor and the
rooted Ubuntu chroot) are not described as active there; where a feature exists only in other builds, this policy
says so.

## The short version

- **Local-first.** Your chats, projects, files and settings live in the app's private storage on your device.
- **No analytics or tracking SDKs of our own, and no sale of data.** Release builds show ads through Google AdMob (see below); we do not sell or share your personal data for advertising.
- **Providers only when you connect them.** Data leaves your phone only to the services you choose to use (your AI/cloud
  provider, GitHub, your own server or PC), and only when you use them.
- **You control deletion.** Uninstalling the app removes its data; in-app wipe/reset options are in Settings.

## What stays on your device

Stored only in the app's private storage unless you share or export it yourself:

- Chats and agent transcripts, projects and files you open or create, terminal output and history
- Settings and preferences, including API keys and sign-in tokens for the services *you* connect
- The Linux environment installed from the app bundle, and tools you install into it in the same build you received
- Notes, to-dos, and files you save in the app
- Troubleshooting reports, only when you generate and share one yourself

**Private Space** additionally encrypts secrets (passwords, API keys, 2FA codes) with AES-256-GCM under a key
wrapped with Argon2id; unlock keys are kept in the hardware-backed Android keystore where available.

The optional **Network Interceptor** feature (not present in the Google Play build) captures traffic of apps you pick,
on this device only, for inspection and replay; captures are stored locally and are only sent anywhere if you export
or share them.

## What is sent off your device, and when

Nothing is sent to us (the developer has no servers for the app). Data goes off-device only in these cases:

1. **The AI/provider you connect.** When you sign in to or add a key for Antigravity (Google), Claude Code
   (Anthropic), Codex (OpenAI), OpenCode (the provider you choose, e.g. OpenRouter, DeepSeek, a local model server),
   or DeepSeek Harness, your prompts and the code, files, images or audio you give that agent are sent to that
   provider so it can respond. Each provider handles that data under its own privacy policy and terms.
2. **Voice features.** When you dictate or talk to the voice assistant, audio is processed to recognise your speech;
   depending on your setup this may use Google speech services or your chosen provider.
3. **GitHub.** When you sign in to GitHub or use Git operations, GitHub receives what those operations send, under
   GitHub's policy. Your token stays on this device.
4. **Your own server or PC (Server mode / Connect to PC).** Chats and files go to the server or computer *you*
   configured, under your control.
5. **Websites you visit in the built-in browser** receive the usual browser requests, like any browser.
6. **Google Play** delivers app updates and any asset packs for this app; Google handles that delivery under Google's
   policies. The Play Core library sends Google device metadata and the app version to serve the right pack.
7. **Advertising (Google AdMob).** Release builds show ads through Google AdMob. To deliver and measure those ads,
   Google may collect the advertising ID, device and app information, and ad-interaction data, under Google's
   policies (see https://policies.google.com/technologies/partner-sites). You can reset or delete your advertising
   ID any time in Android Settings → Security & privacy → Ads. Debug/test builds use Google's test ads instead.

Languages ship inside the app in the Play build; the app does not download language packs at runtime there.

## Permissions and why

- **Internet / network state** — to reach the providers and services you connect.
- **Notifications** — so background agent work can report progress and ask for approval.
- **Files / storage access** — to open your projects and files (the built-in file manager and editor core function).
- **Microphone** (optional) — voice notes, dictation and voice control, only when you use them.
- **Camera** (optional) — only when a feature explicitly asks to take or pick a photo.
- **Package visibility** — agent tooling needs to find installed developer tools and apps on this device; the list is
  read on-device and is not transmitted by the app itself.
- **Display over other apps** (optional) — floating chat/pet windows you enable yourself.
- **Exact alarms / battery-optimization exemption** (optional) — scheduled routines and keeping long agent work
  running in the background, only when you enable them.

Some features of other builds (accessibility automation, VPN capture, device-admin protection, root/ADB/Shizuku
phone control, the rooted Ubuntu chroot) are **disabled in the Play build**.

## Children

Any Agent is a developer tool and is not directed at children under 13 (or the minimum age in your country). We do
not knowingly collect data from children.

## Security

Data at rest is in the app's private storage; Private Space secrets are encrypted as described above. The local
bridge listens on loopback with a per-device security token. Network connections to providers use TLS. No system is
perfectly secure, but we minimise what is stored and never store API keys in plain text outside the app's private
storage / platform keystore mechanisms described here.

## Account deletion

Any Agent has **no account of its own** — there is nothing to sign up for and no Any Agent account to delete. You\nsign in only to the outside services you choose (Google/Antigravity, Anthropic, OpenAI, GitHub, or your own server),\nand those accounts belong to those services:\n\n- **Data on this phone:** uninstall the app, or use the in-app wipes in Settings, to delete it.\n- **Your provider/GitHub account:** delete or close it from that provider's own account settings; chat history you\n  sent to a provider is deleted the same way.\n\n## Deleting your data\n\n- **Uninstall the app** to delete everything it stored on this phone.
- In the app: Settings offers data wipes/resets (for example clearing chats, projects or the whole environment).
- Data already sent to a provider (e.g. your Anthropic/OpenAI/Google account history) is deleted through that
  provider's own account controls.
- A rooted Ubuntu chroot installed by other builds lives outside the app's storage (on `/data/local`); delete it from
  Settings → Where agents run before uninstalling, if you ever used it.

## Changes to this policy

If this policy changes materially, the updated version will be posted at this same address with a new effective date,
and the app version that ships with it will be the one bound by it.

## Contact

Questions about privacy: open an issue at
<https://github.com/mirrorcashbd-coder/any-agent/issues> (please don't post secrets or personal data in public issues).

---

Any Agent is an independent project, not affiliated with Google, Anthropic, OpenAI, OpenCode or DeepSeek. Provider
names are trademarks of their owners, used only to describe compatibility.
