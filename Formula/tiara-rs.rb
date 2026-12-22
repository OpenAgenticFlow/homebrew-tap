class TiaraRs < Formula
  desc "Pure-Rust OpenTiara Human Sidecar daemon with zeroize vault and <100 LOC HITL guard"
  homepage "https://github.com/openkeep/opentiara"
  url "https://github.com/openkeep/opentiara/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "b21fcd1c52677f1a68275b57a4e3a4022e02efc231bef152e8d81cdfe44598b8"
  version "0.4.2"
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
