# Any Agent — public shell repo. READ THIS FIRST (AI agents included).

This repository is **not** the source code. It is the public build/hosting shell for Any Agent:

- **All source code lives in the private repo** `deenmate-dev/any-agent-source`
  (branch `main`). Never commit source code, app code, or history here.
- This repo contains only: `.github/workflows`, issue templates, the Pages docs
  (`docs/`, incl. the privacy policy at /any-agent/privacy-policy.html), `README.md`,
  `PRIVACY.md`, `ISSUE_GUIDE.md`, and this file. Its `main` is a single orphan commit.
- **Builds run from here** (public repo = unlimited Actions minutes):
  Actions → "Play Release (final AAB)" → Run workflow
  (`play-release.yml`). The workflow checks the private source out with the
  `SOURCE_PAT` secret and publishes every output only as an asset of a private
  draft release in the source repo — nothing installable is ever posted here, so
  users always come through Google Play. Check for an already-running run of the
  same workflow before dispatching another.
- **Play Release ONLY — never a debug APK.** Agents must never dispatch
  `anyagent-debug.yml` ("Any Agent Debug APK (preload)") under any circumstances.
  When the maintainer sends several problems, fix them all first and run one
  single Play Release build for the whole batch — no build between problems.
- **Releases are published here**, including the `rootfs-v2` and `netcap-v*` assets the
  app downloads. The release workflow is dispatch-only (manual "Run workflow").
- To change workflows or Pages docs: edit them in the **source** repo, commit there, then
  run `bash scripts/sync-shell.sh` in a source checkout. Editing them only here is lost at
  the next sync — the source repo is the truth.
- Without access to the private repo you can still dispatch builds and download
  artifacts/releases from here; code changes require the private repo.
