class Opentiara < Formula
  desc "Open-source Human Sidecar (MCP) for AI agents — Blind OTP, Live Takeover & PAUSED_FOR_HUMAN"
  homepage "https://github.com/openkeep/opentiara"
  url "https://github.com/openkeep/opentiara/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "0580df52c2678ac2ea93c7c5f2229d80dd23a24d61e4bf3d175cfa1aba85c564"
  version "0.8.0"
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
