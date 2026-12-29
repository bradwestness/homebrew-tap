class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.0.0/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "c0c5219fb918e16758035ff340ead6b13d4ef241fb6c61afe60ee80865df17c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.0.0/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ec49da5e632c77c8c50cd6f93c13e692735b59c1fe7efe030013622be3a93f6"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v1.0.0/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6383a04c95e2917f571898c5402936dafce07b4c2706d1ab3545366add5c362f"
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
