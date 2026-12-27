class Plimsoll < Formula
  desc "VerifiedMark specs, capability confinement, and Z3 formal proofs for Rust"
  homepage "https://plimsoll.westness.cc/"
  url "https://github.com/bradwestness/plimsoll/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "c0ee01f5b71dfa6aaca617638f4b2dacc618f9e3360f96f9d071975c392a4031"
  license "MIT"

  depends_on "rust" => :build
  depends_on "z3"

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/cargo-plimsoll")
  end

  test do
    assert_match "cargo-plimsoll #{version}", shell_output("#{bin}/cargo-plimsoll --version")
  end
end
