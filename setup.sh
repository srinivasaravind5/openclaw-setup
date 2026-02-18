#!/usr/bin/env bash
set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

print_banner() {
  echo ""
  echo -e "${CYAN}${BOLD}"
  echo "  ┌─────────────────────────────────────────────┐"
  echo "  │       OpenClaw Setup Script                  │"
  echo "  │   by HyperNest Labs (hypernestlabs.com)     │"
  echo "  └─────────────────────────────────────────────┘"
  echo -e "${NC}"
  echo ""
}

print_step() {
  echo -e "\n${GREEN}${BOLD}[$1/$TOTAL_STEPS]${NC} ${BOLD}$2${NC}\n"
}

print_success() {
  echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
  echo -e "${YELLOW}!${NC} $1"
}

print_error() {
  echo -e "${RED}✗${NC} $1"
}

TOTAL_STEPS=5

print_banner

# ──────────────────────────────────────────
# Step 1: Check prerequisites
# ──────────────────────────────────────────
print_step 1 "Checking prerequisites"

if ! command -v node &> /dev/null; then
  print_error "Node.js is not installed."
  echo "  Install from https://nodejs.org or via nvm:"
  echo "  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash"
  echo "  nvm install 22"
  exit 1
fi

NODE_VERSION=$(node --version | sed 's/v//' | cut -d. -f1)
if [ "$NODE_VERSION" -lt 22 ]; then
  print_error "Node.js 22+ required. You have v$(node --version)."
  echo "  Update: nvm install 22"
  exit 1
fi
print_success "Node.js $(node --version)"

if ! command -v npm &> /dev/null; then
  print_error "npm is not installed."
  exit 1
fi
print_success "npm $(npm --version)"

# ──────────────────────────────────────────
# Step 2: Install OpenClaw
# ──────────────────────────────────────────
print_step 2 "Installing OpenClaw"

if command -v openclaw &> /dev/null; then
  CURRENT_VERSION=$(openclaw --version 2>/dev/null || echo "unknown")
  print_success "OpenClaw already installed (${CURRENT_VERSION})"
  echo ""
  read -p "  Reinstall/update to latest? [y/N] " -n 1 -r
  echo ""
  if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "  Updating..."
    npm install -g openclaw@latest
    print_success "Updated to latest version"
  fi
else
  echo "  Installing openclaw globally..."
  npm install -g openclaw@latest
  print_success "OpenClaw installed ($(openclaw --version 2>/dev/null || echo 'done'))"
fi

# ──────────────────────────────────────────
# Step 3: Choose a preset
# ──────────────────────────────────────────
print_step 3 "Choose your setup"

echo "  Pick a preset:"
echo ""
echo "    1) Minimal     — Gateway + WebChat only"
echo "    2) Founder     — WhatsApp, Gmail, Calendar, Notion, Linear, GitHub"
echo "    3) Developer   — Slack, Discord, GitHub, Jira, Sentry"
echo "    4) Family      — WhatsApp, Telegram, shared calendar"
echo "    5) Custom      — Pick your own channels"
echo ""
read -p "  Select [1-5]: " PRESET_CHOICE

case $PRESET_CHOICE in
  1) PRESET="minimal"; CHANNELS="" ;;
  2) PRESET="founder"; CHANNELS="whatsapp,gmail,calendar,notion,linear,github" ;;
  3) PRESET="developer"; CHANNELS="slack,discord,github,jira,sentry" ;;
  4) PRESET="family"; CHANNELS="whatsapp,telegram,calendar" ;;
  5) PRESET="custom"; CHANNELS="" ;;
  *) PRESET="minimal"; CHANNELS="" ;;
esac

print_success "Preset: ${PRESET}"

if [ "$PRESET" = "custom" ]; then
  echo ""
  echo "  Available channels:"
  echo "    whatsapp, telegram, discord, slack, signal, imessage"
  echo "    bluebubbles, msteams, matrix, google-chat, webchat"
  echo ""
  echo "  Available integrations:"
  echo "    gmail, calendar, notion, linear, github, jira, sentry, vercel"
  echo ""
  read -p "  Enter channels/integrations (comma-separated): " CHANNELS
  echo "  Selected: ${CHANNELS}"
fi

# ──────────────────────────────────────────
# Step 4: Run onboarding wizard
# ──────────────────────────────────────────
print_step 4 "Running OpenClaw onboarding"

echo "  The OpenClaw onboarding wizard will guide you through:"
echo "    • API key / OAuth subscription setup"
echo "    • Model selection (recommended: Anthropic Opus 4.6)"
echo "    • Channel configuration"
echo "    • Gateway daemon installation"
echo ""
echo -e "  ${BOLD}Starting wizard...${NC}"
echo ""

openclaw onboard --install-daemon

# ──────────────────────────────────────────
# Step 5: Verify
# ──────────────────────────────────────────
print_step 5 "Verifying installation"

echo "  Running openclaw doctor..."
echo ""

openclaw doctor || true

echo ""
echo -e "${CYAN}────────────────────────────────────────────────${NC}"
echo ""
echo -e "  ${BOLD}Setup complete!${NC}"
echo ""
echo "  Your OpenClaw Gateway should be running at:"
echo -e "  ${CYAN}http://localhost:18789${NC}"
echo ""
echo "  Useful commands:"
echo "    openclaw gateway --verbose  — Start Gateway manually"
echo "    openclaw doctor             — Check configuration"
echo "    openclaw channels login     — Pair WhatsApp (QR code)"
echo "    openclaw agent --message    — Talk to your assistant"
echo "    openclaw update             — Update to latest version"
echo ""
if [ -n "$CHANNELS" ]; then
  echo "  Selected channels: ${CHANNELS}"
  echo "  Configure channel tokens in ~/.openclaw/openclaw.json"
  echo ""
fi
echo -e "  ${BOLD}Need expert help?${NC}"
echo "  Full channel setup, security hardening, and custom skills:"
echo -e "  ${CYAN}${BOLD}https://hypernestlabs.com/clawdbot${NC} — \$100 one-time, live in 24 hours"
echo ""
echo -e "${CYAN}────────────────────────────────────────────────${NC}"
echo ""
