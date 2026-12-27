class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v0.14.0/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "9c6677a5ff6b962e933c42e40e526ab2b1700c131bda4dc9d7c05679e1733761"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v0.14.0/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07909286a65931229b80d4fba64ac184781a17756c7a6b7c054e5e2a229c8861"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v0.14.0/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1683d00659b67c7176f7744a336f774dee17bdd35ead5a2c2814a4850883bdd0"
    end
  end

  depends_on "z3"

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
