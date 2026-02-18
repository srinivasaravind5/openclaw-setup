# OpenClaw Setup Script

Interactive setup script for [OpenClaw](https://github.com/openclaw/openclaw) — the 206k-star personal AI assistant. Walks you through installation, configuration, and channel setup in one command.

## Quick Start

```bash
curl -fsSL https://raw.githubusercontent.com/srinivasaravind5/openclaw-setup/main/setup.sh | bash
```

Or clone and run:

```bash
git clone https://github.com/srinivasaravind5/openclaw-setup.git
cd openclaw-setup
chmod +x setup.sh
./setup.sh
```

## What It Does

1. Checks prerequisites (Node.js 22+, npm)
2. Installs OpenClaw globally via npm
3. Runs the onboarding wizard (`openclaw onboard`)
4. Installs the Gateway daemon so it stays running
5. Verifies everything with `openclaw doctor`

## Presets

The script offers preset configurations:

- **Minimal** — Gateway + WebChat only, no channels
- **Founder** — WhatsApp + Gmail + Calendar + Notion + Linear + GitHub
- **Developer** — Slack + Discord + GitHub + Jira + Sentry
- **Family** — WhatsApp + Telegram + shared calendar
- **Custom** — Pick your own channels

## Requirements

- macOS, Linux, or WSL2 on Windows
- Node.js 22+ (`node --version` to check)
- Anthropic API key from [console.anthropic.com](https://console.anthropic.com) or Anthropic Pro/Max subscription

## Uninstall

```bash
npm uninstall -g openclaw
rm -rf ~/.openclaw
```

## Troubleshooting

**"node: command not found"**
Install Node.js from [nodejs.org](https://nodejs.org) or via nvm:
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install 22
```

**"API key invalid"**
Use an Anthropic key (starts with `sk-ant-`), or configure OAuth subscription via `openclaw onboard`.

**"Permission denied"**
Run with `sudo` or fix npm permissions:
```bash
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
export PATH=~/.npm-global/bin:$PATH
```

**General issues**
Run `openclaw doctor` to surface misconfigurations.

---

## Want It Done For You?

This script handles the basics. For full channel setup, security hardening, custom skills, and production-grade configuration:

**[Book a Pro Setup Call](https://hypernestlabs.com/clawdbot) — $100 one-time, live in 24 hours.**

We handle:
- Full installation with up to 5 channel/integration setups
- Security hardening (DM policies, auth, TLS, Tailscale)
- Custom skill development (from $50/skill)
- Integration bundles for specific use cases (from $150)
- 30-minute walkthrough + 7 days of support

Built by [HyperNest Labs](https://hypernestlabs.com) — founder-led engineering for startups.

## License

MIT
