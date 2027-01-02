class Openveto < Formula
  desc "100% Pure-Rust approval and pre-execution verification engine for AI agents (~2ms native hooks)"
  homepage "https://github.com/OpenAgenticFlow/openveto"
  url "https://github.com/OpenAgenticFlow/openveto/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "b1ccf054a0504cdaf26d86a002693bbb0733f8f9626bef8aaeb0ccb73eeef29c"
  license "Apache-2.0"
  head "https://github.com/OpenAgenticFlow/openveto.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "veto-rs")
    bin.install_symlink bin/"openveto" => "veto"
  end

  test do
    output = shell_output("#{bin}/openveto --version")
    assert_match "pure-rust", output
  end
end
