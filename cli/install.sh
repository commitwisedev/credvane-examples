#!/usr/bin/env bash
# Installs the newest credvane CLI release for this machine into ~/.local/bin, after checking the archive against the
# release's SHA256SUMS, and against its build attestation when the GitHub CLI is signed in.
set -euo pipefail

os=$(uname -s | tr '[:upper:]' '[:lower:]')
case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  aarch64 | arm64) arch=arm64 ;;
  *) echo "unsupported machine: $(uname -m)" >&2; exit 1 ;;
esac
name="credvane_${os}_${arch}"
base=https://github.com/commitwisedev/credvane-cli/releases/latest/download

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
curl -fsSLO "$base/$name.tar.gz" -O "$base/SHA256SUMS"
if command -v sha256sum >/dev/null; then
  sha256sum --ignore-missing -c SHA256SUMS
else
  shasum -a 256 --ignore-missing -c SHA256SUMS
fi
# The build attestation proves the archive came from credvane-cli's release workflow. It needs a signed-in gh.
if command -v gh >/dev/null && gh auth status >/dev/null 2>&1; then
  gh attestation verify "$name.tar.gz" -R commitwisedev/credvane-cli
else
  echo "note: not checking the build attestation (needs a signed-in GitHub CLI)" >&2
fi
tar -xzf "$name.tar.gz"
mkdir -p "$HOME/.local/bin"
install "$name/credvane" "$HOME/.local/bin/credvane"
"$HOME/.local/bin/credvane" --version
