class TiaraRs < Formula
  desc "Pure-Rust OpenTiara Human Sidecar daemon with zeroize vault and <100 LOC HITL guard"
  homepage "https://github.com/OpenAgenticFlow/tiara"
  url "https://github.com/OpenAgenticFlow/tiara/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "5f89a378c254c535e219a4b4e061927374d2ca0b578abaf3999baeba60a7fc1d"
  version "1.0.2"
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
