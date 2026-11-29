# Changelog

What changed in each Luther release, newest first. Each line comes from the `## Release notes` section of the pull request linked after it. `scripts/changelog.sh VERSION` adds the next release's section; see [CONTRIBUTING.md](CONTRIBUTING.md#release-notes-and-the-changelog).

## v0.1.2 — 2026-11-29

- Releases include an Android APK (`luther-android-arm64.apk`) with its SHA-256 in `checksums.txt`, so Android users can install without building the app ([#31](https://github.com/AJAmit17/luther/pull/31))
- The site lists all thirteen built-in agents and answers Windows, closed-app notifications and the audit in its questions ([#30](https://github.com/AJAmit17/luther/pull/30))
- The README leads with the one-line installer and Homebrew (`brew install luther`), and states the phone apps are built from source until TestFlight ([#30](https://github.com/AJAmit17/luther/pull/30))
- `docs/PLAN.md` is replaced by `docs/DECISIONS.md`, the design decisions and why ([#30](https://github.com/AJAmit17/luther/pull/30))
- `install.sh` checks that the downloaded archive was built by Luther's release workflow itself, and says when it couldn't check ([#29](https://github.com/AJAmit17/luther/pull/29))

## v0.1.1 — 2026-11-29

- The site has a changelog at https://getluther.pages.dev/changelog/, built from the release notes every pull request now carries ([#26](https://github.com/AJAmit17/luther/pull/26))
- App: Expo SDK 58 patch releases ([#26](https://github.com/AJAmit17/luther/pull/26))
- `luther setup`: from install to the pairing QR in one command ([#25](https://github.com/AJAmit17/luther/pull/25))
- One generic ACP client: every ACP agent is a command line, and `~/.luther/agents.json` adds your own ([#25](https://github.com/AJAmit17/luther/pull/25))
- GitHub Copilot, Kimi Code, Qwen Code, Factory Droid, Grok and Amp are built in ([#25](https://github.com/AJAmit17/luther/pull/25))
- ACP agents compact through their own `/compact`, and get Luther's agent tools over MCP HTTP ([#25](https://github.com/AJAmit17/luther/pull/25))

## v0.1.0 — 2026-11-13

- Go 1.26.11, fixing a remotely triggerable net/http crash (GO-2026-6859) ([#22](https://github.com/AJAmit17/luther/pull/22))
- The preview proxy refuses Service Worker scripts, so a dev page can't sit over artifacts and previews ([#22](https://github.com/AJAmit17/luther/pull/22))
- More private folders are refused, among them `.config/gh`, `.docker`, `.kube`, `.netrc` and the CLIs' credential files ([#22](https://github.com/AJAmit17/luther/pull/22))
- A `luther://thread/<id>?send=` link fills the composer instead of sending without a tap ([#22](https://github.com/AJAmit17/luther/pull/22))
- Release archives carry build-provenance attestations, which `install.sh` verifies when `gh` is signed in; `install.sh` fails instead of silently building `main` ([#22](https://github.com/AJAmit17/luther/pull/22))
- Expo SDK 58 patch releases ([#21](https://github.com/AJAmit17/luther/pull/21))
- One design system for iOS and Android: iOS keeps its native chrome, Android draws the same components instead of Material ones ([#20](https://github.com/AJAmit17/luther/pull/20))
- New Task replaces Send and New Thread; a `luther://send` link only prefills ([#20](https://github.com/AJAmit17/luther/pull/20))
- Redesigned schedule editor, reports, compare, goal, project, files, diff, terminal, branches, pairing and health screens, with loading skeletons and empty states ([#20](https://github.com/AJAmit17/luther/pull/20))
- Two Claude accounts: usage for the CLI's and the desktop app's accounts shown separately ([#19](https://github.com/AJAmit17/luther/pull/19))
- Claude threads can run under a `claude setup-token` account (`luther claude-account`), without touching either login ([#19](https://github.com/AJAmit17/luther/pull/19))
- Design refresh: heat-orange site and app, a light/dark toggle on the site, a centred hero ([#18](https://github.com/AJAmit17/luther/pull/18))
- `luther mcp` gives every agent Luther's tools: show an artifact page in the thread, and start, message and wait for other threads ([#9](https://github.com/AJAmit17/luther/pull/9))
- Walkthroughs: ✨ on a diff starts a thread that explains the change as a page ([#9](https://github.com/AJAmit17/luther/pull/9))
- Roles: `~/.luther/templates/<name>.md` plus a built-in read-only reviewer, picked on the new-thread sheet ([#9](https://github.com/AJAmit17/luther/pull/9))
- Goals, unattended schedules, comparing agents side by side, restarts ([#9](https://github.com/AJAmit17/luther/pull/9))
- Workbench: git branches and stashes, a richer composer, file editing, read-aloud, health ([#9](https://github.com/AJAmit17/luther/pull/9))
- The site moves to https://getluther.pages.dev ([#8](https://github.com/AJAmit17/luther/pull/8))
- A website for Luther ([#7](https://github.com/AJAmit17/luther/pull/7))
- Effort and fast mode for every agent that offers them, set from a thinking sheet in the app ([#5](https://github.com/AJAmit17/luther/pull/5))
- The agents' own logos for OpenCode, Devin and Oh My Pi ([#5](https://github.com/AJAmit17/luther/pull/5))
- Three ways to reach the Mac with nothing installed on the phone: Tailscale Funnel, a quick Cloudflare tunnel, or a named one ([#4](https://github.com/AJAmit17/luther/pull/4))
- Security hardening: admin token only from loopback, symlink-safe home paths, one-time preview links ([#4](https://github.com/AJAmit17/luther/pull/4))
- Android theme and native UI, photos in chat, markdown tables ([#3](https://github.com/AJAmit17/luther/pull/3))
- Oh My Pi, and each agent's real model list in the new-thread sheet ([#3](https://github.com/AJAmit17/luther/pull/3))
- The Relay identity: mark, wordmark, app icon and artwork; Apache 2.0 licence ([#2](https://github.com/AJAmit17/luther/pull/2))
- `luther start`, `stop` and `status`; Devin over ACP; Git actions scoped to a chosen repository in multi-repo folders ([#1](https://github.com/AJAmit17/luther/pull/1))
- Usage tab: daily token burn, per-model and cache breakdowns, reported costs ([#1](https://github.com/AJAmit17/luther/pull/1))
