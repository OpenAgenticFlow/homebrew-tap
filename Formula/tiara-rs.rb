class TiaraRs < Formula
  desc "Pure-Rust OpenTiara Human Sidecar daemon with zeroize vault and <100 LOC HITL guard"
  homepage "https://github.com/openkeep/opentiara"
  url "https://github.com/openkeep/opentiara/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "845e9e069b2a71490c53df9164e6708be4a36f7183d2ed9cf80ea21110f98dbc"
  version "0.4.0"
  license "Apache-2.0"
  head "https://github.com/openkeep/opentiara.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "tiara-rs")
  end

  test do
    output = shell_output("#{bin}/tiara-rs guard-check --action navigate")
    assert_match "PAUSED_FOR_HUMAN", output
  end
end
