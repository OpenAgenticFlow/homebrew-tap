class Opentiara < Formula
  desc "Open-source Human Sidecar (MCP) for AI agents — Blind OTP, Live Takeover & PAUSED_FOR_HUMAN"
  homepage "https://github.com/openkeep/opentiara"
  url "https://github.com/openkeep/opentiara/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "2c9fb0620ffd1b5bff87bbe8c0abe5ab99cb4345189d11b564982145548d913b"
  version "0.6.0"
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
