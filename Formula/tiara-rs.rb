class TiaraRs < Formula
  desc "Pure-Rust OpenTiara Human Sidecar daemon with zeroize vault and <100 LOC HITL guard"
  homepage "https://github.com/OpenAgenticFlow/tiara"
  url "https://github.com/OpenAgenticFlow/tiara/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "28f79058b6d72e864e17dd3d434d72f92feb776214a39db9c964efca89cf31a0"
  version "1.0.3"
  license "Apache-2.0"
  head "https://github.com/OpenAgenticFlow/tiara.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "tiara-rs")
  end

  test do
    output = shell_output("#{bin}/tiara-rs guard-check --action navigate")
    assert_match "PAUSED_FOR_HUMAN", output
  end
end
