class Terrane < Formula
  desc "Agent-first, SMT-verified systems language for WebAssembly and native AOT"
  homepage "https://terrane.westness.cc/"
  license "MIT"

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.1.0/terrane-native-aarch64-apple-darwin.tar.gz"
      sha256 "e9acfbccd67da12d3d42b5c72e443a3f5164288a3d3d638b8a58a546ef039496"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/terrane/releases/download/v1.1.0/terrane-native-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efcbe54c99dd3977c3a6163936ccd415963d9bbcdc85d804da07dc3b97aa0d9b"
    end
    on_intel do
      url "https://github.com/bradwestness/terrane/releases/download/v1.1.0/terrane-native-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "310c1199e3e50ea584ec34e8282f3075843188655a051de68c73fbfadbaded31"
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
