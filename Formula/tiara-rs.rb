class TiaraRs < Formula
  desc "Pure-Rust OpenTiara Human Sidecar daemon with zeroize vault and <100 LOC HITL guard"
  homepage "https://github.com/openkeep/opentiara"
  url "https://github.com/openkeep/opentiara/archive/refs/tags/v1.0.5.tar.gz"
  sha256 "493603fe41ce8cbec0421b97e669d01c93bf8c2333f078aa05d7a4a258e7db0a"
  version "1.0.5"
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
