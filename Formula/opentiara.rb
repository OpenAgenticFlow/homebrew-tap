class Opentiara < Formula
  desc "Open-source Human Sidecar (MCP) for AI agents — Blind OTP, Live Takeover & PAUSED_FOR_HUMAN"
  homepage "https://github.com/OpenAgenticFlow/tiara"
  url "https://github.com/OpenAgenticFlow/tiara/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "5f89a378c254c535e219a4b4e061927374d2ca0b578abaf3999baeba60a7fc1d"
  version "1.0.2"
  license "Apache-2.0"
  head "https://github.com/OpenAgenticFlow/tiara.git", branch: "main"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"src/cli.mjs" => "opentiara"
    bin.install_symlink libexec/"src/cli.mjs" => "tiara"
  end

  test do
    output = shell_output("#{bin}/opentiara --help")
    assert_match "OpenTiara", output
  end
end
