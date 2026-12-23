class Opentiara < Formula
  desc "Open-source Human Sidecar (MCP) for AI agents — Blind OTP, Live Takeover & PAUSED_FOR_HUMAN"
  homepage "https://github.com/openkeep/opentiara"
  url "https://github.com/openkeep/opentiara/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "bb6d904b582fd6cf395470429850e349a80a5803c4876241bb14c173691a5bc5"
  version "0.5.1"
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
