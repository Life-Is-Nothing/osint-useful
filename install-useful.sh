#!/usr/bin/env bash
# Reinstall pack OSINT utile (Tier S+A) — pas le full arsenal 50Go
set -euo pipefail
export PATH="$HOME/.local/bin:$HOME/go/bin:$PATH"
VENV="$HOME/tools/osint/venv"
python3 -m venv "$VENV"
# shellcheck disable=SC1091
source "$VENV/bin/activate"
pip install -U pip -q
pip install -q holehe maigret socialscan h8mail dnstwist dnsrecon sherlock-project ghunt bbot phoneinfoga 'lxml>=6,<7'
for cmd in holehe maigret socialscan h8mail dnstwist dnsrecon sherlock ghunt bbot phoneinfoga; do
  [[ -x "$VENV/bin/$cmd" ]] && ln -sfn "$VENV/bin/$cmd" "$HOME/.local/bin/$cmd"
done
go install github.com/tomnomnom/assetfinder@latest
go install github.com/projectdiscovery/katana/cmd/katana@latest
go install github.com/sensepost/gowitness@latest
go install github.com/tomnomnom/httprobe@latest
go install github.com/lc/gau/v2/cmd/gau@latest
echo "OK pack utile"
