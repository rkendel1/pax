#!/usr/bin/env bash
# Usage: render-formula.sh VERSION SHA256SUMS > Formula/pax-cli.rb
set -euo pipefail

version="$1"
sums="$2"

sha() {
  local file="pax-${version}-$1.tar.gz" value
  value="$(awk -v f="$file" '$2 == f { print $1 }' "$sums")"
  [[ -n "$value" ]] || { echo "no checksum for $file in $sums" >&2; return 1; }
  printf '%s' "$value"
}

arm_mac="$(sha aarch64-apple-darwin)"
intel_mac="$(sha x86_64-apple-darwin)"
arm_linux="$(sha aarch64-unknown-linux-gnu)"
intel_linux="$(sha x86_64-unknown-linux-gnu)"
base="https://github.com/rkendel1/pax/releases/download/v${version}"

cat <<FORMULA
class PaxCli < Formula
  desc "Inspect project tooling and delegate to the native tool"
  homepage "https://github.com/rkendel1/pax"
  license "MIT"

  on_macos do
    on_arm do
      url "${base}/pax-${version}-aarch64-apple-darwin.tar.gz"
      sha256 "${arm_mac}"
    end
    on_intel do
      url "${base}/pax-${version}-x86_64-apple-darwin.tar.gz"
      sha256 "${intel_mac}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/pax-${version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "${arm_linux}"
    end
    on_intel do
      url "${base}/pax-${version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "${intel_linux}"
    end
  end

  def install
    bin.install "pax"
  end

  test do
    assert_match "pax #{version}", shell_output("#{bin}/pax --version")
  end
end
FORMULA
