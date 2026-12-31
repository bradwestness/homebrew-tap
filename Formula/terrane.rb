class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.0/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "db470051f93cfa14c2aa4ac2591a40512c20131ff945b09f2ac3ca7c185eceee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.0/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "574416c6629a00b82d3452b2ae321367d61b5b5a77a80bc33a30d4b424b44fb7"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v1.2.0/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45e3876a6fca5404f1d27be7bbc32aa246b6996e29e6e977e8a9f6669953f5e2"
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
