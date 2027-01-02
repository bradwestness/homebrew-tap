class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.2/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "8afd44d8444f6dc3deab959943d918cfdbdab7abd5c982bfd0fda9645b27f088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.2/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5fd8b21de7cdd91233d945d784aaed2b267184a7bff8c5c1d5a9ba98a28a6014"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.2/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "474b0f71fea16a7316d337100005735750217193e3a0b6b885c49a6c49134129"
    end
  end

  def install
    %w[terrane terrane-build terrane-verify terrane-net terrane-mcp].each do |bin_name|
      bin.install bin_name if File.exist?(bin_name)
    end
    pkgshare.install "plates" if Dir.exist?("plates")
  end

  test do
    assert_match "terrane #{version}", shell_output("#{bin}/terrane --version")
    assert_match "std/core", shell_output("#{bin}/terrane std list core")
  end
end
