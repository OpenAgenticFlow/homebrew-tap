class Opentiara < Formula
  desc "Open-source Human Sidecar (MCP) for AI agents — Blind OTP, Live Takeover & PAUSED_FOR_HUMAN"
  homepage "https://github.com/openkeep/opentiara"
  url "https://github.com/openkeep/opentiara/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "abef4c3ecc64e0f071985656d014b216ec78da62c4e4dcd4a07e566e4d059e7b"
  version "0.6.1"
  license "Apache-2.0"
  head "https://github.com/openkeep/opentiara.git", branch: "main"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"src/cli.mjs" => "opentiara"
  end

  test do
    output = shell_output("#{bin}/opentiara --help")
    assert_match "OpenTiara", output
  end
end
