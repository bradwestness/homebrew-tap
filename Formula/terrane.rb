class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.1/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "16da68ba3cb02b0aa26d1f39ecd6e3b59c2582d9537c7a76b40375cae391ddf2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.1/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88b16be04b3dddfaeeaa3adc7fae2ccc256ed1ead2f133fa071f3e9604e723fc"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.1/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc33b868b997b70ed43e24c714e406c5220a705e0e9b9eb74f137b2a1ff051ae"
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
